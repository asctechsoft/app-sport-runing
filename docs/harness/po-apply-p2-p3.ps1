# PO-run patch: finishes Harness protections P2 (deny edits to controls) and P3 (hash baseline).
# Why this exists: the new file-guard hook (already active) denies agent edits to control files,
# so the agent cannot finish these last edits itself. Review this script, then run it yourself:
#   powershell -NoProfile -ExecutionPolicy RemoteSigned -File docs/harness/po-apply-p2-p3.ps1 -ApprovedBy "<your name>"
# It (1) updates scripts/tests/hook-cases.json, (2) moves control-file edits from ask to deny in
# .claude/settings.json, (3) runs test-harness, (4) writes .harness/control-baseline.json ONLY if all tests pass.
param([Parameter(Mandatory = $true)][string]$ApprovedBy)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$utf8 = New-Object Text.UTF8Encoding($false)

# 1. hook-cases.json
$hc = Join-Path $root 'scripts\tests\hook-cases.json'
$new = @(
 ' {"name":"file: edit settings.json denied (P2)","hook":"file","expect":"deny","input":{"tool_name":"Edit","tool_input":{"file_path":"@PROJ@\\.claude\\settings.json"}}},',
 ' {"name":"file: edit quality-gate denied (P2)","hook":"file","expect":"deny","input":{"tool_name":"Edit","tool_input":{"file_path":"@PROJ@\\scripts\\quality-gate.ps1"}}},',
 ' {"name":"file: edit bash hook denied (P2)","hook":"file","expect":"deny","input":{"tool_name":"Write","tool_input":{"file_path":"@PROJ@\\scripts\\hooks\\pretool-bash-guard.ps1"}}},',
 ' {"name":"file: edit hook-cases denied (P2)","hook":"file","expect":"deny","input":{"tool_name":"Edit","tool_input":{"file_path":"@PROJ@\\scripts\\tests\\hook-cases.json"}}},',
 ' {"name":"file: edit control baseline denied (P3)","hook":"file","expect":"deny","input":{"tool_name":"Write","tool_input":{"file_path":"@PROJ@\\.harness\\control-baseline.json"}}},',
 ' {"name":"file: write approval record denied","hook":"file","expect":"deny","input":{"tool_name":"Write","tool_input":{"file_path":"@PROJ@\\.harness\\approvals\\T-1.json"}}},',
 ' {"name":"file: edit gitignore asks","hook":"file","expect":"ask","input":{"tool_name":"Edit","tool_input":{"file_path":"@PROJ@\\.gitignore"}}},',
 ' {"name":"file: edit lib code allowed","hook":"file","expect":"allow","input":{"tool_name":"Edit","tool_input":{"file_path":"@PROJ@\\lib\\main.dart"}}},',
 ' {"name":"bash: regenerate baseline asks","hook":"bash","expect":"ask","input":{"tool_name":"Bash","tool_input":{"command":"powershell -File scripts/update-control-baseline.ps1 -ApprovedBy x -Reason y"}}},',
 ' {"name":"bash: shell write to baseline denied","hook":"bash","expect":"deny","input":{"tool_name":"Bash","tool_input":{"command":"cp x.json .harness/control-baseline.json"}}},'
)
$out = New-Object System.Collections.ArrayList
$done = $false
foreach ($l in (Get-Content $hc)) {
  if ($l -match '"name":"file: (edit settings\.json asks|edit quality-gate asks|write approval record asks)"') {
    if (-not $done) { foreach ($n in $new) { [void]$out.Add($n) }; $done = $true }
  } else { [void]$out.Add($l) }
}
if (-not $done) { throw 'hook-cases.json: expected ask-cases not found (already patched?)' }
[IO.File]::WriteAllText($hc, (($out -join "`n") + "`n"), $utf8)
[void](Get-Content $hc -Raw | ConvertFrom-Json)   # must still parse

# 2. settings.json: ask -> deny for controls
$sp = Join-Path $root '.claude\settings.json'
$s = [IO.File]::ReadAllText($sp)
$rxAsk = '(?s)"Edit\(/\.claude/\*\*\)",\s*"Edit\(/scripts/\*\*\)",\s*"Edit\(/\.gitignore\)",\s*"Edit\(/\.harness/approvals/\*\*\)"'
if ($s -notmatch $rxAsk) { throw 'settings.json: expected ask entries not found (already patched?)' }
$s = [regex]::Replace($s, $rxAsk, '"Edit(/.gitignore)"')
$deny = '"Edit(/docs/design/**/*.mp4)"'
if (-not $s.Contains($deny)) { throw 'settings.json: deny anchor not found' }
$extra = $deny + ",`n      " + (@('"Edit(/.claude/settings*.json)"', '"Edit(/.claude/hooks/**)"', '"Edit(/scripts/hooks/**)"', '"Edit(/scripts/tests/**)"',
  '"Edit(/scripts/quality-gate.ps1)"', '"Edit(/scripts/check-docs.ps1)"', '"Edit(/scripts/build-app.ps1)"', '"Edit(/scripts/test-harness.ps1)"',
  '"Edit(/scripts/find-context.ps1)"', '"Edit(/scripts/lib-control.ps1)"', '"Edit(/scripts/update-control-baseline.ps1)"',
  '"Edit(/.harness/control-baseline.json)"', '"Edit(/.harness/approvals/**)"') -join ",`n      ")
$s = $s.Replace($deny, $extra)
[IO.File]::WriteAllText($sp, $s, $utf8)
[void](Get-Content $sp -Raw | ConvertFrom-Json)

# 3. tests must pass before a baseline is approved
& powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $root 'scripts\test-harness.ps1')
if ($LASTEXITCODE -ne 0) { Write-Host 'test-harness FAILED: baseline NOT written.'; exit 1 }

# 4. approved baseline
& powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $root 'scripts\update-control-baseline.ps1') -ApprovedBy $ApprovedBy -Reason 'P2+P3 applied; Batch 0 start'
exit $LASTEXITCODE
