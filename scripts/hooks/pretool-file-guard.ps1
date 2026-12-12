# PreToolUse hook (matcher: Read|Edit|Write|MultiEdit|NotebookEdit|Glob|Grep).
# Protects sensitive config, original design assets, files outside the project, harness controls.
# Heuristic and bypassable by shell tricks; permissions.deny and the OS remain separate layers.
$ErrorActionPreference = 'Stop'
[Console]::InputEncoding = [System.Text.Encoding]::UTF8
$script:Proj = $env:CLAUDE_PROJECT_DIR
function Log-Decision([string]$d, [string]$id, [string]$p) {
  try {
    $dir = Join-Path $script:Proj '.harness\logs'
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
    $line = (@{ ts = (Get-Date).ToUniversalTime().ToString('o'); hook = 'file-guard'; decision = $d; rule = $id; path = $p } | ConvertTo-Json -Compress)
    Add-Content -Path (Join-Path $dir 'hook-decisions.jsonl') -Value $line -Encoding UTF8
  } catch {}
}
function Out-Deny([string]$id, [string]$msg, [string]$p) { Log-Decision 'deny' $id $p; [Console]::Error.WriteLine("BLOCKED by project hook [$id]: $msg"); exit 2 }
function Out-Ask([string]$id, [string]$msg, [string]$p) {
  Log-Decision 'ask' $id $p
  $o = @{ hookSpecificOutput = @{ hookEventName = 'PreToolUse'; permissionDecision = 'ask'; permissionDecisionReason = "[$id] $msg" } }
  [Console]::Out.WriteLine(($o | ConvertTo-Json -Compress -Depth 5)); exit 0
}
try { $in = ([Console]::In.ReadToEnd()) | ConvertFrom-Json } catch { [Console]::Error.WriteLine('BLOCKED by project hook [parse]: cannot parse hook input (fail-closed).'); exit 2 }
if (-not $script:Proj) { $script:Proj = [string]$in.cwd }
if (-not $script:Proj) { $script:Proj = (Get-Location).Path }
$tool = [string]$in.tool_name
$p = $null
foreach ($k in 'file_path', 'notebook_path', 'path') { if ($in.tool_input.PSObject.Properties.Name -contains $k -and $in.tool_input.$k) { $p = [string]$in.tool_input.$k; break } }
if (-not $p) { exit 0 }
$n = $p -replace '^/([A-Za-z])/', '$1:\'
$n = $n -replace '/', '\'
if (-not [IO.Path]::IsPathRooted($n)) { $n = Join-Path $script:Proj $n }
try { $n = [IO.Path]::GetFullPath($n) } catch { Out-Deny 'bad-path' 'Unresolvable path.' $p }
$low = $n.ToLowerInvariant()
$projN = ([IO.Path]::GetFullPath($script:Proj)).TrimEnd('\').ToLowerInvariant()
$leaf = [IO.Path]::GetFileName($low)
$isExample = $leaf -match '\.(example|sample|template)$'
$sens = '(^google-services\.json$|^googleservice-info\.plist$|^\.env($|\.)|\.jks$|\.keystore$|\.p12$|\.pfx$|\.pem$|^key\.properties$|^service[-_]?account.*\.json$|^firebase-adminsdk.*\.json$)'
if (-not $isExample -and $leaf -match $sens) { Out-Deny 'sensitive-file' 'Sensitive configuration/secret file: do not read, edit or print it.' $p }
$isWrite = $tool -in @('Edit', 'Write', 'MultiEdit', 'NotebookEdit')
if ($isWrite) {
  if ($low -match '[\\/]docs[\\/]design[\\/].*\.(png|jpe?g|webp|gif|mp4)$') { Out-Deny 'design-assets' 'Original design assets must not be modified.' $p }
  $tempOk = (Join-Path $env:TEMP 'claude').ToLowerInvariant()
  $homeOk = (Join-Path $env:USERPROFILE '.claude\projects').ToLowerInvariant()
  if (-not $low.StartsWith($projN) -and -not $low.StartsWith($tempOk) -and -not $low.StartsWith($homeOk)) { Out-Deny 'outside-project' 'Writing outside the project folder is not allowed.' $p }
  $rel = ''
  if ($low.StartsWith($projN)) { $rel = $low.Substring($projN.Length).TrimStart('\') }
  if ($rel -match '^\.harness\\(approvals\\|control-baseline\.json$)') { Out-Deny 'human-approval-record' 'Approval records and the control baseline are created only by the Product Owner, not by an agent.' $p }
  if ($rel -match '^(\.claude\\settings(\.local)?\.json|\.claude\\hooks\\|scripts\\hooks\\|scripts\\tests\\|scripts\\(lib|lib-control|quality-gate|check-docs|build-app|test-harness|find-context|update-control-baseline)(\.ps1)?)') {
    Out-Deny 'harness-control' 'Harness controls (settings, hooks, Quality Gate scripts, their tests) are changed only by the Product Owner. Never edit them to get past a Quality Gate.' $p
  }
  if ($rel -match '^\.gitignore$') { Out-Ask 'gitignore' 'Editing .gitignore needs Human approval (could expose secrets).' $p }
}
exit 0
