<#
 Context finder: locate the specs and source documents for an ID or keyword without reading all docs.
 Usage: powershell -NoProfile -File scripts/find-context.ps1 -Query FR-M03-15  (or AC-29, BR-AL-07, SCR-18, ADR-008, "recovery")
 Exit: 0 found, 3 nothing found (treat as "spec missing": stop and ask, do not guess).
#>
param([Parameter(Mandatory = $true)][string]$Query, [string]$Root = '')
if (-not $Root) { $Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path }
$specs = Join-Path $Root 'docs\specs\core-tracking'
$hits = @()
if (Test-Path $specs) { $hits += @(Get-ChildItem $specs -Filter *.md | Select-String -SimpleMatch -Pattern $Query -List | ForEach-Object { 'SPEC   ' + $_.Path.Substring($Root.Length).TrimStart('\') }) }
$docs = @(Get-ChildItem (Join-Path $Root 'docs') -Recurse -Include *.md -File -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notmatch '\\specs\\' })
$src = @($docs | Select-String -SimpleMatch -Pattern $Query | Select-Object -First 15 | ForEach-Object { 'SOURCE ' + $_.Path.Substring($Root.Length).TrimStart('\') + ':' + $_.LineNumber })
$hits += $src
if ($hits.Count -eq 0) { Write-Host ('NO CONTEXT for "' + $Query + '". Spec may be missing: stop and ask the Product Owner / check docs/specs/spec-index.md.'); exit 3 }
$hits | Select-Object -First 30 | ForEach-Object { Write-Host $_ }
Write-Host 'Next: read docs/specs/implementation-readiness.md for the owning module before planning.'
exit 0
