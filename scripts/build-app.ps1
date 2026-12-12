<#
 Build foundation. Refuses to build unless a Flutter project exists and (unless -SkipGateCheck, used by quality-gate itself)
 the latest quality gate verdict is PASS for a Release or Feature task within 24h.
 Usage: powershell -NoProfile -ExecutionPolicy RemoteSigned -File scripts/build-app.ps1 [-Target apk|appbundle] [-Mode debug|release] [-Flavor <name>]
 Exit: 0 built, 1 build failed, 2 not run / not applicable.
#>
param([ValidateSet('apk', 'appbundle')][string]$Target = 'apk', [ValidateSet('debug', 'release')][string]$Mode = 'debug', [string]$Flavor = '', [switch]$SkipGateCheck, [string]$Root = '')
$ErrorActionPreference = 'Continue'
if (-not $Root) { $Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path }
if (-not (Test-Path (Join-Path $Root 'pubspec.yaml'))) { Write-Host 'NOT APPLICABLE: no Flutter project (pubspec.yaml absent).'; exit 2 }
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) { Write-Host 'NOT RUN: flutter not found on PATH.'; exit 2 }
if (-not $SkipGateCheck) {
  $lg = Join-Path $Root '.harness\logs\latest-gate.json'
  if (-not (Test-Path $lg)) { Write-Host 'NOT RUN: no quality gate result. Run scripts/quality-gate.ps1 first.'; exit 2 }
  $g = Get-Content $lg -Raw | ConvertFrom-Json
  $age = (Get-Date).ToUniversalTime() - ([datetime]::Parse($g.timestamp)).ToUniversalTime()
  if ($g.overall -ne 'PASS' -or $age.TotalHours -gt 24 -or ($g.task_class -notin 'Release', 'Feature', 'HighRisk')) { Write-Host ('NOT RUN: latest gate is ' + $g.overall + ' class ' + $g.task_class + ' age ' + [int]$age.TotalHours + 'h; need PASS within 24h.'); exit 2 }
}
$dir = Join-Path $Root '.harness\logs'; New-Item -ItemType Directory -Force -Path $dir | Out-Null
$log = Join-Path $dir ('build-' + (Get-Date).ToString('yyyyMMdd-HHmmss') + '.log')
$a = @('build', $Target, ('--' + $Mode)); if ($Flavor) { $a += @('--flavor', $Flavor) }
Push-Location $Root
try { $out = & flutter @a 2>&1 | Out-String; $code = $LASTEXITCODE } finally { Pop-Location }
[IO.File]::WriteAllText($log, ('$ flutter ' + ($a -join ' ') + "`r`n" + $out + "`r`nexit=" + $code), (New-Object Text.UTF8Encoding($false)))
Write-Host ('flutter build exit ' + $code + '; log ' + $log)
if ($code -ne 0) { exit 1 }
exit 0
