# Shared helpers for the control-file baseline (dot-sourced; not run directly).
function Get-ControlFiles([string]$Root) {
  $list = New-Object System.Collections.ArrayList
  foreach ($p in '.claude/settings.json', 'scripts/quality-gate.ps1', 'scripts/check-docs.ps1', 'scripts/build-app.ps1',
                 'scripts/test-harness.ps1', 'scripts/find-context.ps1', 'scripts/lib-control.ps1',
                 'scripts/update-control-baseline.ps1', 'scripts/tests/hook-cases.json') {
    if (Test-Path (Join-Path $Root $p)) { [void]$list.Add($p) }
  }
  $hd = Join-Path $Root 'scripts/hooks'
  if (Test-Path $hd) {
    Get-ChildItem -Path $hd -File | Sort-Object Name | ForEach-Object { [void]$list.Add('scripts/hooks/' + $_.Name) }
  }
  return ,@($list)
}
function Get-NormalizedHash([string]$Path) {
  $bytes = [IO.File]::ReadAllBytes($Path)
  $keep = New-Object System.Collections.Generic.List[byte]
  foreach ($b in $bytes) { if ($b -ne 13) { $keep.Add($b) } }
  $sha = [Security.Cryptography.SHA256]::Create()
  try { return ([BitConverter]::ToString($sha.ComputeHash($keep.ToArray())) -replace '-', '').ToLowerInvariant() } finally { $sha.Dispose() }
}
