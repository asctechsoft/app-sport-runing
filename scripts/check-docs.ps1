<#
 Documentation Quality Gate (verifiable checks only).
 Usage: powershell -NoProfile -ExecutionPolicy RemoteSigned -File scripts/check-docs.ps1 [-Root <dir>] [-LogDir <dir>]
 Exit codes: 0 = all checks PASS; 1 = at least one FAIL; 2 = nothing failed but a check was NOT RUN / NOT APPLICABLE
 Writes <LogDir>/check-docs-<timestamp>.log and .json with real results. Never prints file contents of sensitive files.
#>
param([string]$Root = '', [string]$LogDir = '')
$ErrorActionPreference = 'Stop'
if (-not $Root) { $Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path }
if (-not $LogDir) { $LogDir = Join-Path $Root '.harness\logs' }
if (-not (Test-Path $LogDir)) { New-Item -ItemType Directory -Force -Path $LogDir | Out-Null }
$stamp = (Get-Date).ToString('yyyyMMdd-HHmmss')
$results = New-Object System.Collections.ArrayList
$logLines = New-Object System.Collections.ArrayList
function Add-Result([string]$id, [string]$status, [string]$detail) {
  [void]$results.Add([pscustomobject]@{ id = $id; status = $status; detail = $detail })
  $l = ('[{0}] {1} - {2}' -f $status, $id, $detail); [void]$logLines.Add($l); Write-Host $l
}
function Read-Text([string]$p) { if (Test-Path -LiteralPath $p) { [IO.File]::ReadAllText($p, [Text.Encoding]::UTF8) } else { '' } }
function Rel([string]$p) { $p.Substring($Root.Length).TrimStart('\') }

# 1. required files
$required = @(
 'AGENTS.md','CLAUDE.md','.gitignore','.claude/settings.json',
 'docs/requirements/PRD.md','docs/requirements/business-context.md','docs/requirements/functional-requirements.md',
 'docs/requirements/non-functional-requirements.md','docs/requirements/user-stories.md','docs/requirements/acceptance-criteria.md',
 'docs/requirements/traceability-matrix.md','docs/requirements/open-questions.md','docs/requirements/requirement-quality-gate.md',
 'docs/business-rules/business-rules.md',
 'docs/design/design-context.md','docs/design/screen-specifications.md','docs/design/ui-gap-report.md','docs/design/design-quality-gate.md',
 'docs/architecture/architecture.md','docs/architecture/architecture-quality-gate.md','docs/architecture/data-model.md',
 'docs/decisions/technology-constraints.md','docs/decisions/ADR-000-index.md',
 'docs/specs/spec-index.md','docs/specs/frozen-rules.md','docs/specs/implementation-readiness.md','docs/specs/core-tracking/README.md',
 'docs/harness/harness-quality-gate.md',
 'docs/plans/core-tracking-task-plan.md','docs/plans/dev-context-B0-T01.md',
 'scripts/check-docs.ps1','scripts/quality-gate.ps1','scripts/build-app.ps1','scripts/find-context.ps1','scripts/test-harness.ps1',
 'scripts/hooks/pretool-bash-guard.ps1','scripts/hooks/pretool-file-guard.ps1','scripts/hooks/posttool-evidence.ps1'
)
$missing = @($required | Where-Object { -not (Test-Path (Join-Path $Root $_)) })
if ($missing.Count -eq 0) { Add-Result 'DOC-01 required-files' 'PASS' ("{0} required files exist" -f $required.Count) } else { Add-Result 'DOC-01 required-files' 'FAIL' ('missing: ' + ($missing -join ', ')) }

# 2. markdown links
$mdFiles = @(Get-ChildItem -Path $Root -Recurse -Include *.md -File | Where-Object { $_.FullName -notmatch '\\(\.git|\.harness|node_modules)\\' })
$bad = New-Object System.Collections.ArrayList; $nLinks = 0
foreach ($f in $mdFiles) {
  $txt = Read-Text $f.FullName
  $txt = [regex]::Replace($txt, '(?s)```.*?```', '')
  $txt = [regex]::Replace($txt, '`[^`\n]*`', '')
  foreach ($m in [regex]::Matches($txt, '\]\(([^)\s]+)\)')) {
    $t = $m.Groups[1].Value
    if ($t -match '^(https?:|mailto:|#|<)' -or $t -match '[{}*]') { continue }
    $t = ($t -split '#')[0]; if (-not $t) { continue }
    $nLinks++
    $full = Join-Path $f.DirectoryName ($t -replace '/', '\')
    if (-not (Test-Path -LiteralPath $full)) { [void]$bad.Add(("{0} -> {1}" -f (Rel $f.FullName), $t)) }
  }
}
if ($bad.Count -eq 0) { Add-Result 'DOC-02 relative-links' 'PASS' ("{0} links in {1} md files resolve" -f $nLinks, $mdFiles.Count) } else { Add-Result 'DOC-02 relative-links' 'FAIL' ("{0} broken: {1}" -f $bad.Count, (($bad | Select-Object -First 8) -join '; ')) }

# 3. requirement IDs referenced vs defined
$frText = Read-Text (Join-Path $Root 'docs/requirements/functional-requirements.md')
$frDef = @{}; foreach ($m in [regex]::Matches($frText, '(?m)^\|\s*(FR-[A-Z]+[0-9]*-\d+)\s*\|')) { $frDef[$m.Groups[1].Value] = $true }
$acText = Read-Text (Join-Path $Root 'docs/requirements/acceptance-criteria.md')
$acDef = @{}; foreach ($m in [regex]::Matches($acText, '(?m)^\|\s*(AC-\d+)\s*\|')) { $acDef[$m.Groups[1].Value] = $true }
$brText = Read-Text (Join-Path $Root 'docs/business-rules/business-rules.md')
$brDef = @{}; $brStatus = @{}
foreach ($m in [regex]::Matches($brText, '(?m)^\|\s*(BR-[A-Z]+-\d+)\s*\|(.*)$')) { $brDef[$m.Groups[1].Value] = $true; $cols = $m.Groups[2].Value -split '\|'; $brStatus[$m.Groups[1].Value] = ($cols | ForEach-Object { $_.Trim() } | Where-Object { $_ -in 'Approved', 'Proposed', 'Pending' } | Select-Object -Last 1) }
$scopeFiles = @(); if (Test-Path (Join-Path $Root 'docs')) { $scopeFiles = @(Get-ChildItem -Path (Join-Path $Root 'docs') -Recurse -Include *.md -File | Where-Object { $_.FullName -match '\\docs\\(specs|architecture|decisions)\\' }) }
$badId = New-Object System.Collections.ArrayList
foreach ($f in $scopeFiles) {
  $t = Read-Text $f.FullName
  foreach ($m in [regex]::Matches($t, '\bFR-[A-Z]+[0-9]*-\d+\b')) { if (-not $frDef.ContainsKey($m.Value)) { [void]$badId.Add((Rel $f.FullName) + ':' + $m.Value) } }
  foreach ($m in [regex]::Matches($t, '\bAC-\d+\b')) { if (-not $acDef.ContainsKey($m.Value)) { [void]$badId.Add((Rel $f.FullName) + ':' + $m.Value) } }
  foreach ($m in [regex]::Matches($t, '\bBR-[A-Z]+-\d+\b')) { if (-not $brDef.ContainsKey($m.Value)) { [void]$badId.Add((Rel $f.FullName) + ':' + $m.Value) } }
  foreach ($m in [regex]::Matches($t, '\bADR-\d{3}\b')) { if ($m.Value -ne 'ADR-000' -and -not (Test-Path (Join-Path $Root ('docs/decisions/' + $m.Value + '.md')))) { [void]$badId.Add((Rel $f.FullName) + ':' + $m.Value) } }
}
$badId = @($badId | Sort-Object -Unique)
if ($badId.Count -eq 0) { Add-Result 'DOC-03 requirement-ids' 'PASS' ("FR {0}, AC {1}, BR {2} defined; every FR/AC/BR/ADR reference in specs, architecture, decisions resolves" -f $frDef.Count, $acDef.Count, $brDef.Count) } else { Add-Result 'DOC-03 requirement-ids' 'FAIL' ("{0} unresolved: {1}" -f $badId.Count, (($badId | Select-Object -First 8) -join '; ')) }

# 4. approval status integrity
$probs = New-Object System.Collections.ArrayList
$frozen = Read-Text (Join-Path $Root 'docs/specs/frozen-rules.md')
$sect = ($frozen -split '## 2\.')[0]
foreach ($m in [regex]::Matches($sect, '(?m)^\|\s*(BR-[A-Z]+-\d+)\s*\|')) { if ($brStatus[$m.Groups[1].Value] -ne 'Approved') { [void]$probs.Add('frozen-rules lists non-Approved ' + $m.Groups[1].Value) } }
$allowedReady = @('Ready', 'Ready with Conditions', 'Blocked', 'Technical Spike Required')
$ctDir = Join-Path $Root 'docs/specs/core-tracking'
if (-not (Test-Path $ctDir)) { [void]$probs.Add('docs/specs/core-tracking missing') } else {
foreach ($f in Get-ChildItem -Path $ctDir -Filter '[0-9]*.md') {
  $t = Read-Text $f.FullName
  if ($t -match '\*\*Implementation Readiness\*\*\s*\|\s*\*\*([^*]+)\*\*') { if ($allowedReady -notcontains $Matches[1].Trim()) { [void]$probs.Add($f.Name + ' readiness value invalid: ' + $Matches[1]) } } else { [void]$probs.Add($f.Name + ' has no readiness value') }
}
}
$decDir = Join-Path $Root 'docs/decisions'
if (Test-Path $decDir) { foreach ($f in Get-ChildItem -Path $decDir -Filter 'ADR-0[0-9][0-9].md') {
  $t = Read-Text $f.FullName
  if ($t -notmatch '(?m)^## Status\s*\r?\n(Accepted|Proposed)') { [void]$probs.Add($f.Name + ' status line missing or unknown') }
} }
foreach ($f in @($scopeFiles)) {
  if ((Read-Text $f.FullName) -match '(?i)(Human Approval|Product Owner)[^\n]{0,40}(approved|ph.{1,2} duy.{1,2}t)[^\n]{0,30}(Gate|cu.{1,3}i c.{1,3}ng)') { [void]$probs.Add('possible unrecorded final approval claim in ' + (Rel $f.FullName)) }
}
if ($probs.Count -eq 0) { Add-Result 'DOC-04 approval-status' 'PASS' 'frozen rules only Approved BRs; readiness values valid; ADR status lines valid; no final-approval claim found' } else { Add-Result 'DOC-04 approval-status' 'FAIL' ($probs -join '; ') }

# 5. sensitive config vs Git policy
$git = Get-Command git -ErrorAction SilentlyContinue
if (-not $git -or -not (Test-Path (Join-Path $Root '.git'))) { Add-Result 'DOC-05 git-config-policy' 'NOT RUN' 'git or repository not available' }
else {
  Push-Location $Root
  try {
    $tracked = @(& git ls-files 2>$null)
    $staged = @(& git diff --cached --name-only 2>$null)
    $pat = '(^|/)(google-services\.json|GoogleService-Info\.plist|\.env(\.[^/]*)?|key\.properties|local\.properties|[^/]*\.(jks|keystore|p12|pfx|pem)|service[-_]?account[^/]*\.json|firebase-adminsdk[^/]*\.json)$'
    $hit = @(($tracked + $staged) | Where-Object { $_ -match $pat -and $_ -notmatch '\.(example|sample|template)$' } | Sort-Object -Unique)
    $ign = @('google-services.json', 'android/app/src/dev/google-services.json', '.env', 'key.properties', 'app.jks', 'build/x.apk', 'logs/a.log')
    $notIgn = @($ign | Where-Object { & git check-ignore -q $_ 2>$null; $LASTEXITCODE -ne 0 })
    $mustTrack = @('pubspec.lock', 'lib/main.dart', 'docs/design/img_logo.png', 'docs/specs/spec-index.md', '.claude/settings.json', 'AGENTS.md')
    $wrongIgn = @($mustTrack | Where-Object { & git check-ignore -q $_ 2>$null; $LASTEXITCODE -eq 0 })
    $pr = New-Object System.Collections.ArrayList
    if ($hit.Count) { [void]$pr.Add('tracked/staged sensitive files: ' + ($hit -join ', ')) }
    if ($notIgn.Count) { [void]$pr.Add('expected ignored but not: ' + ($notIgn -join ', ')) }
    if ($wrongIgn.Count) { [void]$pr.Add('wrongly ignored: ' + ($wrongIgn -join ', ')) }
    if ($pr.Count -eq 0) { Add-Result 'DOC-05 git-config-policy' 'PASS' 'no sensitive file tracked/staged; secret patterns ignored; pubspec.lock, source, docs, design assets, .claude/settings.json not ignored' } else { Add-Result 'DOC-05 git-config-policy' 'FAIL' ($pr -join '; ') }
  } finally { Pop-Location }
}

$fail = @($results | Where-Object { $_.status -eq 'FAIL' }).Count
$nr = @($results | Where-Object { $_.status -in 'NOT RUN', 'NOT APPLICABLE' }).Count
$overall = 'PASS'; $code = 0
if ($fail -gt 0) { $overall = 'FAIL'; $code = 1 } elseif ($nr -gt 0) { $overall = 'INCOMPLETE'; $code = 2 }
Write-Host ("OVERALL: {0} (exit {1})" -f $overall, $code)
$base = Join-Path $LogDir ('check-docs-' + $stamp)
[IO.File]::WriteAllLines($base + '.log', [string[]]$logLines, (New-Object Text.UTF8Encoding($false)))
([pscustomobject]@{ tool = 'check-docs'; timestamp = (Get-Date).ToUniversalTime().ToString('o'); overall = $overall; exit_code = $code; results = $results } | ConvertTo-Json -Depth 5) | Set-Content -Path ($base + '.json') -Encoding UTF8
exit $code
