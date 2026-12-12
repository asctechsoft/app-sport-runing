<#
 Regenerates .harness/control-baseline.json (SHA-256 of the Harness control files).
 FOR THE PRODUCT OWNER. The baseline is an APPROVED reference: run this only after the PO has
 reviewed a deliberate change to settings, hooks or Quality Gate scripts. It must never be run
 to hide a failing CONTROL-01 check. Agents: do not run this; the bash hook asks for approval.
 Usage: powershell -NoProfile -ExecutionPolicy RemoteSigned -File scripts/update-control-baseline.ps1 -ApprovedBy "<name>" -Reason "<why>"
 Hash is computed on content with CR removed so that Git line-ending conversion does not matter.
#>
param(
  [Parameter(Mandatory = $true)][string]$ApprovedBy,
  [Parameter(Mandatory = $true)][string]$Reason,
  [string]$Root
)
$ErrorActionPreference = 'Stop'
if (-not $Root) { $Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path }
. (Join-Path $PSScriptRoot 'lib-control.ps1')
$files = Get-ControlFiles $Root
$entries = [ordered]@{}
foreach ($f in $files) { $entries[$f] = Get-NormalizedHash (Join-Path $Root $f) }
$doc = [ordered]@{
  note        = 'Approved baseline of Harness control files. Changed only by the Product Owner via scripts/update-control-baseline.ps1.'
  approved_by = $ApprovedBy
  reason      = $Reason
  approved_at = (Get-Date).ToUniversalTime().ToString('o')
  algorithm   = 'SHA-256 over file content with CR removed'
  files       = $entries
}
$dir = Join-Path $Root '.harness'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
[IO.File]::WriteAllText((Join-Path $dir 'control-baseline.json'), ($doc | ConvertTo-Json -Depth 5), (New-Object Text.UTF8Encoding($false)))
Write-Host ("Baseline written: {0} files, approved_by={1}" -f $entries.Count, $ApprovedBy)
exit 0
