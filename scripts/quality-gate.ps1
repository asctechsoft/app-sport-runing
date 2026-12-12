<#
 Development Quality Gate foundation. Runs REAL commands and records REAL exit codes.
 Usage: powershell -NoProfile -ExecutionPolicy RemoteSigned -File scripts/quality-gate.ps1 -Task <Documentation|SmallBugFix|Feature|HighRisk|Spike|Release> [-TaskId <id>] [-Integration] [-Build] [-Root <dir>]
 Statuses: PASS | FAIL | NOT RUN | NOT APPLICABLE.  Optional checks never change the verdict.
 Verdict : PASS only if every REQUIRED check is PASS. Any REQUIRED FAIL -> FAIL (exit 1).
           Otherwise REQUIRED NOT RUN / NOT APPLICABLE -> INCOMPLETE (exit 2). Never PASS on missing conditions.
 Does NOT approve anything on behalf of the Product Owner.
#>
param(
  [Parameter(Mandatory = $true)][ValidateSet('Documentation', 'SmallBugFix', 'Feature', 'HighRisk', 'Spike', 'Release')][string]$Task,
  [string]$TaskId = 'unspecified',
  [switch]$Integration, [switch]$Build,
  [string]$Root = ''
)
$ErrorActionPreference = 'Continue'
if (-not $Root) { $Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path }
$stamp = (Get-Date).ToString('yyyyMMdd-HHmmss')
$runDir = Join-Path $Root ('.harness\logs\gate-' + $stamp)
New-Item -ItemType Directory -Force -Path $runDir | Out-Null
$req = @{
  Documentation = @('DOCS')
  SmallBugFix   = @('DOCS', 'FORMAT', 'ANALYZE', 'TEST')
  Feature       = @('DOCS', 'FORMAT', 'ANALYZE', 'TEST', 'REVIEW')
  HighRisk      = @('DOCS', 'FORMAT', 'ANALYZE', 'TEST', 'INTEGRATION', 'REVIEW', 'APPROVAL')
  Spike         = @('DOCS')
  Release       = @('DOCS', 'FORMAT', 'ANALYZE', 'TEST', 'INTEGRATION', 'REVIEW', 'BUILD', 'APPROVAL')
}[$Task]
if ($Integration -and ($req -notcontains 'INTEGRATION')) { $req += 'INTEGRATION' }
if ($Build -and ($req -notcontains 'BUILD')) { $req += 'BUILD' }
$res = New-Object System.Collections.ArrayList
function Add-Step([string]$id, [string]$status, [string]$detail, $code, [string]$log) {
  $isReq = $req -contains $id
  [void]$res.Add([pscustomobject]@{ check = $id; required = $isReq; status = $status; exit_code = $code; detail = $detail; log = $log })
  $r = 'optional'; if ($isReq) { $r = 'REQUIRED' }
  Write-Host ('[{0}] {1} ({2}) {3}' -f $status, $id, $r, $detail)
}
function Invoke-Step([string]$id, [string]$exe, [string[]]$cmdArgs) {
  $log = Join-Path $runDir ($id.ToLower() + '.log')
  if (-not (Get-Command $exe -ErrorAction SilentlyContinue)) { Add-Step $id 'NOT RUN' ($exe + ' not found on PATH') $null $null; return }
  Push-Location $Root
  try { $out = & $exe @cmdArgs 2>&1 | Out-String; $code = $LASTEXITCODE } finally { Pop-Location }
  [IO.File]::WriteAllText($log, ('$ ' + $exe + ' ' + ($cmdArgs -join ' ') + "`r`n" + $out + "`r`nexit=" + $code), (New-Object Text.UTF8Encoding($false)))
  $st = 'FAIL'; if ($code -eq 0) { $st = 'PASS' }
  Add-Step $id $st ('exit ' + $code) $code ($log.Substring($Root.Length).TrimStart('\'))
}
$hasFlutter = Test-Path (Join-Path $Root 'pubspec.yaml')

# DOCS (runs the documentation gate; its own exit code is the result)
$docLog = Join-Path $runDir 'docs.log'
$o = & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $PSScriptRoot 'check-docs.ps1') -Root $Root -LogDir $runDir 2>&1 | Out-String
$dc = $LASTEXITCODE
[IO.File]::WriteAllText($docLog, $o + "`r`nexit=" + $dc, (New-Object Text.UTF8Encoding($false)))
$dst = 'FAIL'; if ($dc -eq 0) { $dst = 'PASS' } elseif ($dc -eq 2) { $dst = 'NOT RUN' }
Add-Step 'DOCS' $dst ('check-docs exit ' + $dc) $dc ($docLog.Substring($Root.Length).TrimStart('\'))

# CONTROL-01: Harness control files must match the PO-approved baseline (.harness/control-baseline.json).
# Required for every task type. Mismatch = FAIL; missing baseline = NOT RUN (gate cannot PASS).
if ($req -notcontains 'CONTROL') { $req += 'CONTROL' }
$cb = Join-Path $Root '.harness\control-baseline.json'
$libc = Join-Path $PSScriptRoot 'lib-control.ps1'
if (-not (Test-Path $cb) -or -not (Test-Path $libc)) {
  Add-Step 'CONTROL' 'NOT RUN' 'no approved control baseline (.harness/control-baseline.json)' $null $null
} else {
  try {
    . $libc
    $base = Get-Content $cb -Raw | ConvertFrom-Json
    $bad = New-Object System.Collections.ArrayList
    $names = @($base.files.PSObject.Properties | ForEach-Object { $_.Name })
    foreach ($n in $names) {
      $p = Join-Path $Root $n
      if (-not (Test-Path $p)) { [void]$bad.Add($n + ' (missing)'); continue }
      if ((Get-NormalizedHash $p) -ne [string]$base.files.$n) { [void]$bad.Add($n + ' (changed)') }
    }
    foreach ($n in (Get-ControlFiles $Root)) { if ($names -notcontains $n) { [void]$bad.Add($n + ' (not in baseline)') } }
    if ($bad.Count -eq 0) { Add-Step 'CONTROL' 'PASS' ('{0} control files match baseline approved by {1}' -f $names.Count, $base.approved_by) 0 $null }
    else { Add-Step 'CONTROL' 'FAIL' ('control files differ from approved baseline: ' + ($bad -join '; ')) 1 $null }
  } catch { Add-Step 'CONTROL' 'FAIL' ('baseline check error: ' + $_.Exception.Message) 1 $null }
}

# Flutter checks
if (-not $hasFlutter) {
  foreach ($id in 'FORMAT', 'ANALYZE', 'TEST', 'INTEGRATION', 'BUILD') { Add-Step $id 'NOT APPLICABLE' 'no Flutter project (pubspec.yaml absent)' $null $null }
} else {
  Invoke-Step 'FORMAT' 'dart' @('format', '--output=none', '--set-exit-if-changed', 'lib', 'test')
  Invoke-Step 'ANALYZE' 'flutter' @('analyze')
  if (Test-Path (Join-Path $Root 'test')) { Invoke-Step 'TEST' 'flutter' @('test') } else { Add-Step 'TEST' 'NOT RUN' 'test/ directory absent' $null $null }
  if (($req -contains 'INTEGRATION') -and (Test-Path (Join-Path $Root 'integration_test'))) { Invoke-Step 'INTEGRATION' 'flutter' @('test', 'integration_test') }
  elseif ($req -contains 'INTEGRATION') { Add-Step 'INTEGRATION' 'NOT RUN' 'integration_test/ absent or no device/scope given' $null $null }
  else { Add-Step 'INTEGRATION' 'NOT RUN' 'not requested for this task type' $null $null }
  if ($req -contains 'BUILD') { Invoke-Step 'BUILD' 'powershell.exe' @('-NoProfile', '-ExecutionPolicy', 'RemoteSigned', '-File', (Join-Path $PSScriptRoot 'build-app.ps1'), '-SkipGateCheck', '-Root', $Root) }
  else { Add-Step 'BUILD' 'NOT RUN' 'not requested for this task type' $null $null }
}

# REVIEW result file (written by a reviewer; must say approve with zero blocking findings)
$rv = Join-Path $Root ('.harness\reviews\' + $TaskId + '.json')
if (Test-Path $rv) {
  try { $j = Get-Content $rv -Raw | ConvertFrom-Json; if ($j.verdict -eq 'approve' -and [int]$j.blocking -eq 0) { Add-Step 'REVIEW' 'PASS' ('review by ' + $j.reviewer) 0 $null } else { Add-Step 'REVIEW' 'FAIL' ('verdict=' + $j.verdict + ' blocking=' + $j.blocking) 1 $null } } catch { Add-Step 'REVIEW' 'FAIL' 'review file unreadable' 1 $null }
} else { Add-Step 'REVIEW' 'NOT RUN' ('no review result at .harness/reviews/' + $TaskId + '.json') $null $null }

# Human approval record (must be created by the Product Owner, never by an agent)
$ap = Join-Path $Root ('.harness\approvals\' + $TaskId + '.json')
if (Test-Path $ap) {
  try { $a = Get-Content $ap -Raw | ConvertFrom-Json; if ($a.approved_by -and $a.task -eq $TaskId) { Add-Step 'APPROVAL' 'PASS' ('approval record by ' + $a.approved_by) 0 $null } else { Add-Step 'APPROVAL' 'FAIL' 'approval record incomplete' 1 $null } } catch { Add-Step 'APPROVAL' 'FAIL' 'approval file unreadable' 1 $null }
} else { Add-Step 'APPROVAL' 'NOT RUN' ('no human approval record at .harness/approvals/' + $TaskId + '.json') $null $null }

$failReq = @($res | Where-Object { $_.required -and $_.status -eq 'FAIL' }).Count
$gapReq = @($res | Where-Object { $_.required -and $_.status -in 'NOT RUN', 'NOT APPLICABLE' }).Count
$overall = 'PASS'; $code = 0
if ($failReq -gt 0) { $overall = 'FAIL'; $code = 1 } elseif ($gapReq -gt 0) { $overall = 'INCOMPLETE'; $code = 2 }
Write-Host ('VERDICT: {0} (exit {1}) task={2} class={3}' -f $overall, $code, $TaskId, $Task)
$summary = [pscustomobject]@{ tool = 'quality-gate'; timestamp = (Get-Date).ToUniversalTime().ToString('o'); task_class = $Task; task_id = $TaskId; overall = $overall; exit_code = $code; required = $req; results = $res }
$json = $summary | ConvertTo-Json -Depth 6
[IO.File]::WriteAllText((Join-Path $runDir 'results.json'), $json, (New-Object Text.UTF8Encoding($false)))
[IO.File]::WriteAllText((Join-Path $Root '.harness\logs\latest-gate.json'), $json, (New-Object Text.UTF8Encoding($false)))
exit $code
