<#
 Harness self-test. Verifies CONFIGURATION and runs each hook SCRIPT standalone with simulated Claude Code JSON.
 This does NOT prove Claude Code itself invokes the hooks: that needs a live session (see docs/harness/harness-quality-gate.md).
 Usage: powershell -NoProfile -ExecutionPolicy RemoteSigned -File scripts/test-harness.ps1 [-SkipHooks]
 Exit 0 = every test passed, 1 = at least one failed.
#>
param([switch]$SkipHooks, [string]$Root = '')
$ErrorActionPreference = 'Continue'
if (-not $Root) { $Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path }
$out = New-Object System.Collections.ArrayList
function T([string]$group, [string]$name, [bool]$ok, [string]$detail) {
  $st = 'FAIL'; if ($ok) { $st = 'PASS' }
  [void]$out.Add([pscustomobject]@{ group = $group; name = $name; status = $st; detail = $detail })
  Write-Host ('[{0}] {1}: {2} {3}' -f $st, $group, $name, $detail)
}
function Parse-Json([string]$p) { try { return (Get-Content -LiteralPath $p -Raw -Encoding UTF8 | ConvertFrom-Json) } catch { return $null } }
function Front([string]$p) {
  $t = [IO.File]::ReadAllText($p, [Text.Encoding]::UTF8)
  if ($t -match '(?s)^---\r?\n(.*?)\r?\n---') { $h = @{}; foreach ($l in ($Matches[1] -split '\r?\n')) { if ($l -match '^([A-Za-z_-]+):\s*(.*)$') { $h[$Matches[1]] = $Matches[2].Trim() } }; return $h }
  return $null
}

# A. JSON configuration
$settingsPath = Join-Path $Root '.claude\settings.json'
$s = Parse-Json $settingsPath
T 'config' 'settings.json parses' ($null -ne $s) $settingsPath
T 'config' 'hook-cases.json parses' ($null -ne (Parse-Json (Join-Path $Root 'scripts\tests\hook-cases.json'))) ''
if ($s) {
  T 'config' 'defaultMode is not bypassPermissions' ($s.permissions.defaultMode -ne 'bypassPermissions') ('defaultMode=' + $s.permissions.defaultMode)
  $deny = @($s.permissions.deny)
  foreach ($need in 'Bash(git push', 'Bash(git merge', 'Bash(firebase deploy', 'Read(**/google-services.json)', 'Bash(rm -rf', 'Bash(gcloud') { T 'config' ('deny contains ' + $need) (@($deny | Where-Object { $_ -like ($need + '*') }).Count -gt 0) '' }
  $hookCmds = @(); foreach ($ev in $s.hooks.PSObject.Properties) { foreach ($g in $ev.Value) { foreach ($h in $g.hooks) { $hookCmds += [string]$h.command } } }
  T 'config' 'hook events are supported names' (@($s.hooks.PSObject.Properties.Name | Where-Object { $_ -notin 'PreToolUse', 'PostToolUse' }).Count -eq 0) (($s.hooks.PSObject.Properties.Name) -join ',')
  foreach ($c in $hookCmds) { if ($c -match 'scripts/hooks/([\w\-]+\.ps1)') { T 'config' ('hook script exists: ' + $Matches[1]) (Test-Path (Join-Path $Root ('scripts\hooks\' + $Matches[1]))) '' } }
}

# B. PowerShell syntax
foreach ($f in Get-ChildItem -Path (Join-Path $Root 'scripts') -Recurse -Filter *.ps1) {
  $errs = $null; $tok = $null
  [void][System.Management.Automation.Language.Parser]::ParseFile($f.FullName, [ref]$tok, [ref]$errs)
  $bad = 0; if ($errs) { $bad = $errs.Count }
  T 'syntax' $f.Name ($bad -eq 0) (('{0} parse errors' -f $bad) + $(if ($bad) { ': ' + $errs[0].Message } else { '' }))
}

# C. hooks, simulated input
if (-not $SkipHooks) {
  $cases = Parse-Json (Join-Path $Root 'scripts\tests\hook-cases.json')
  $env:CLAUDE_PROJECT_DIR = $Root
  foreach ($c in $cases) {
    $script = 'pretool-bash-guard.ps1'; if ($c.hook -eq 'file') { $script = 'pretool-file-guard.ps1' }
    if ($c.PSObject.Properties.Name -contains 'raw') { $json = [string]$c.raw } else { $json = (($c.input | ConvertTo-Json -Depth 6 -Compress)) -replace '@PROJ@', ($Root -replace '\\', '\\') }
    if ($c.PSObject.Properties.Name -notcontains 'raw') { $o = $c.input | ConvertTo-Json -Depth 6 -Compress; $o = $o.Replace('@PROJ@', ($Root -replace '\\', '\\')); $json = $o }
    $res = $json | & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $Root ('scripts\hooks\' + $script)) 2>$null
    $code = $LASTEXITCODE
    $actual = 'allow'
    if ($code -eq 2) { $actual = 'deny' } elseif ($code -eq 0 -and (($res | Out-String) -match '"permissionDecision":"ask"')) { $actual = 'ask' } elseif ($code -ne 0) { $actual = 'error(' + $code + ')' }
    T 'hook-sim' $c.name ($actual -eq $c.expect) ('expected ' + $c.expect + ', got ' + $actual)
  }
}

# D. structure of skills, agents, rules
$skills = 'analyze-requirement', 'plan-feature', 'develop-feature', 'fix-bug', 'code-review', 'run-quality-gate', 'qa-testing', 'build-app', 'prepare-release'
foreach ($n in $skills) {
  $p = Join-Path $Root ('.claude\skills\' + $n + '\SKILL.md'); $ok = $false; $d = 'missing'
  if (Test-Path $p) { $h = Front $p; $body = [IO.File]::ReadAllText($p, [Text.Encoding]::UTF8)
    $ok = ($h -and $h['name'] -eq $n -and $h['description'] -and $body -match '## Input' -and $body -match '## Workflow' -and $body -match '## Output' -and $body -match '## Stop conditions' -and $body -match '## Done when'); $d = 'frontmatter+sections' }
  T 'skills' $n $ok $d
}
$agents = 'architect-reviewer', 'code-reviewer', 'test-engineer', 'security-reviewer', 'qa-engineer'
foreach ($n in $agents) {
  $p = Join-Path $Root ('.claude\agents\' + $n + '.md'); $ok = $false; $d = 'missing'
  if (Test-Path $p) { $h = Front $p; $ok = ($h -and $h['name'] -eq $n -and $h['description'] -and $h['tools']); $d = 'frontmatter name/description/tools' }
  T 'agents' $n $ok $d
}
foreach ($n in 'architecture', 'coding', 'testing', 'security', 'firebase', 'ui-ux', 'git', 'documentation') {
  T 'rules' $n (Test-Path (Join-Path $Root ('.claude\rules\' + $n + '.md'))) ''
}
T 'instructions' 'CLAUDE.md imports AGENTS.md' ((Test-Path (Join-Path $Root 'CLAUDE.md')) -and ([IO.File]::ReadAllText((Join-Path $Root 'CLAUDE.md')) -match '(?m)^@AGENTS\.md\s*$')) ''

# E. documentation gate (real run)
$null = & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $Root 'scripts\check-docs.ps1') -Root $Root 2>&1
T 'gate' 'check-docs on real repo exits 0' ($LASTEXITCODE -eq 0) ('exit ' + $LASTEXITCODE)

# F. missing spec behaviour
$null = & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $Root 'scripts\find-context.ps1') -Query ('NOSUCH-' + [guid]::NewGuid().ToString('N')) 2>&1
T 'context' 'unknown query -> exit 3 (spec missing: stop and ask)' ($LASTEXITCODE -eq 3) ('exit ' + $LASTEXITCODE)
$null = & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $Root 'scripts\find-context.ps1') -Query 'FR-M03-15' 2>&1
T 'context' 'known FR resolves to a spec -> exit 0' ($LASTEXITCODE -eq 0) ('exit ' + $LASTEXITCODE)

# G. quality gate behaviours
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('harness-empty-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $tmp | Out-Null
$null = & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $Root 'scripts\check-docs.ps1') -Root $tmp -LogDir (Join-Path $tmp 'logs') 2>&1
T 'gate' 'check-docs on empty root fails (exit 1), not PASS' ($LASTEXITCODE -eq 1) ('exit ' + $LASTEXITCODE)
$null = & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $Root 'scripts\quality-gate.ps1') -Task Feature -TaskId selftest -Root $tmp 2>&1
T 'gate' 'quality-gate failing docs returns FAIL (exit 1)' ($LASTEXITCODE -eq 1) ('exit ' + $LASTEXITCODE)
$null = & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $Root 'scripts\quality-gate.ps1') -Task Feature -TaskId selftest -Root $Root 2>&1
$hasPub = Test-Path (Join-Path $Root 'pubspec.yaml')
if ($hasPub) { T 'gate' 'quality-gate on real repo (Flutter project present)' $true ('exit ' + $LASTEXITCODE + ' (informational)') }
else { T 'gate' 'quality-gate without Flutter project is INCOMPLETE (exit 2), never PASS' ($LASTEXITCODE -eq 2) ('exit ' + $LASTEXITCODE) }
$null = & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $Root 'scripts\build-app.ps1') -Root $Root 2>&1
if (-not $hasPub) { T 'gate' 'build-app without Flutter project -> exit 2 (NOT APPLICABLE)' ($LASTEXITCODE -eq 2) ('exit ' + $LASTEXITCODE) }
Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue

$fail = @($out | Where-Object { $_.status -eq 'FAIL' }).Count
$pass = @($out | Where-Object { $_.status -eq 'PASS' }).Count
Write-Host ('SUMMARY: {0} PASS, {1} FAIL' -f $pass, $fail)
$dir = Join-Path $Root '.harness\logs'; New-Item -ItemType Directory -Force -Path $dir | Out-Null
([pscustomobject]@{ tool = 'test-harness'; timestamp = (Get-Date).ToUniversalTime().ToString('o'); pass = $pass; fail = $fail; results = $out } | ConvertTo-Json -Depth 5) | Set-Content -Path (Join-Path $dir ('test-harness-' + (Get-Date).ToString('yyyyMMdd-HHmmss') + '.json')) -Encoding UTF8
if ($fail -gt 0) { exit 1 }
exit 0
