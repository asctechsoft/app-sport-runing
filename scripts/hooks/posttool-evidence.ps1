# PostToolUse hook (matcher: Bash). Records that a verification-type command ran.
# It does NOT decide pass/fail: real results and exit codes are written by scripts/quality-gate.ps1.
$ErrorActionPreference = 'SilentlyContinue'
[Console]::InputEncoding = [System.Text.Encoding]::UTF8
$proj = $env:CLAUDE_PROJECT_DIR
try { $in = ([Console]::In.ReadToEnd()) | ConvertFrom-Json } catch { exit 0 }
if (-not $proj) { $proj = [string]$in.cwd }
if (-not $proj) { exit 0 }
$cmd = [string]$in.tool_input.command
if ($cmd -notmatch '(?i)(scripts[\\/](check-docs|quality-gate|build-app|test-harness)|flutter\s+(analyze|test|build)|dart\s+format)') { exit 0 }
$dir = Join-Path $proj '.harness\logs'
if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
$short = $cmd; if ($short.Length -gt 300) { $short = $short.Substring(0, 300) }
$short = [regex]::Replace($short, '[A-Za-z0-9_\-]{32,}', '<redacted>')
$resp = $in.tool_response
$errPresent = $false; $interrupted = $false
if ($resp -is [string]) { $errPresent = $resp.Length -gt 0 -and $resp -match '(?i)error' }
elseif ($resp) { if ($resp.PSObject.Properties.Name -contains 'stderr' -and $resp.stderr) { $errPresent = $true }; if ($resp.PSObject.Properties.Name -contains 'interrupted') { $interrupted = [bool]$resp.interrupted } }
$line = @{ ts = (Get-Date).ToUniversalTime().ToString('o'); tool_use_id = [string]$in.tool_use_id; command = $short; stderr_present = $errPresent; interrupted = $interrupted; note = 'ran; not a pass/fail verdict' } | ConvertTo-Json -Compress
Add-Content -Path (Join-Path $dir 'evidence.jsonl') -Value $line -Encoding UTF8
exit 0
