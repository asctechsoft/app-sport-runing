# PreToolUse hook (matcher: Bash). Reads Claude Code hook JSON from stdin.
# deny  -> stderr reason + exit 2 (blocks the call)
# ask   -> JSON permissionDecision "ask" on stdout, exit 0
# allow -> exit 0 silently
# Fails CLOSED on unparsable input (exit 2). If this script cannot even be launched,
# Claude Code treats a non-2 exit as non-blocking: permissions.deny in settings.json is the first layer.
# Heuristic text matching only: NOT an OS-level sandbox. Obfuscated commands may evade it.
$ErrorActionPreference = 'Stop'
[Console]::InputEncoding = [System.Text.Encoding]::UTF8
function Out-Deny([string]$id, [string]$msg, [string]$cmd) {
  try {
    $dir = Join-Path $script:Proj '.harness\logs'
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
    $short = $cmd; if ($short.Length -gt 160) { $short = $short.Substring(0,160) }
    $short = [regex]::Replace($short, '[A-Za-z0-9_\-]{32,}', '<redacted>')
    $line = (@{ ts = (Get-Date).ToUniversalTime().ToString('o'); hook = 'bash-guard'; decision = 'deny'; rule = $id; cmd = $short } | ConvertTo-Json -Compress)
    Add-Content -Path (Join-Path $dir 'hook-decisions.jsonl') -Value $line -Encoding UTF8
  } catch {}
  [Console]::Error.WriteLine("BLOCKED by project hook [$id]: $msg")
  exit 2
}
function Out-Ask([string]$id, [string]$msg) {
  $o = @{ hookSpecificOutput = @{ hookEventName = 'PreToolUse'; permissionDecision = 'ask'; permissionDecisionReason = "[$id] $msg" } }
  [Console]::Out.WriteLine(($o | ConvertTo-Json -Compress -Depth 5))
  exit 0
}
$script:Proj = $env:CLAUDE_PROJECT_DIR
try {
  $raw = [Console]::In.ReadToEnd()
  $in = $raw | ConvertFrom-Json
} catch {
  [Console]::Error.WriteLine('BLOCKED by project hook [parse]: cannot parse hook input (fail-closed).')
  exit 2
}
if (-not $script:Proj) { $script:Proj = [string]$in.cwd }
if (-not $script:Proj) { $script:Proj = (Get-Location).Path }
$cmd = [string]$in.tool_input.command
if ([string]::IsNullOrWhiteSpace($cmd)) { exit 0 }

$launcher = '(?i)(\bbash\s+-c\b|\bsh\s+-c\b|\bcmd(\.exe)?\s+/c\b|\bpowershell(\.exe)?\b[^|;&\n]*-(c|command|encodedcommand|enc)\b|\bpwsh\b[^|;&\n]*-(c|command)\b|\biex\b|Invoke-Expression|\beval\b)'
$stripped = [regex]::Replace($cmd, '"[^"]*"|''[^'']*''', '""')
$scan = $stripped
if ($cmd -match $launcher) { $scan = $cmd }   # quoted text may be code: scan it raw
# harmless redirections (2>&1, >/dev/null, >$null) are not writes
$scan = [regex]::Replace($scan, '\d?>&\d|\d?>>?\s*(\$null|/dev/null|nul)\b', '')

$writeVerb = '(?i)(\brm\b|\bdel\b|\berase\b|Remove-Item|\bmv\b|\bmove\b|Move-Item|\bcp\b|\bcopy\b|Copy-Item|Set-Content|Add-Content|Out-File|New-Item|\bmkdir\b|\bmd\b|\btee\b|\brd\b|\brmdir\b|Rename-Item|\bren\b|\bsed\s+-i|>>?)'
$sensNames = '(google-services\.json|GoogleService-Info\.plist|(^|[\\/\s''"])\.env(\.[\w\-]+)?(?![\w\.\-])|\.jks\b|\.keystore\b|\.p12\b|\.pfx\b|\.pem\b|key\.properties|service[-_]?account[\w\-\.]*\.json|firebase-adminsdk[\w\-\.]*\.json)'
$sensNames2 = '(?i)' + $sensNames

# git subcommand position: `git`, then optional global options (-C <dir>, -c <k=v>, --flag[=v], -p), then the subcommand
$gitPre = '\bgit(?:\s+(?:-[Cc]\s+\S+|--[\w-]+(?:=\S+)?|-[pP]))*\s+'
$deny = @(
  @('git-push',      ('(?i)' + $gitPre + 'push\b'),                            'git push is not allowed for agents. Ask the Product Owner.'),
  @('git-merge',     ('(?i)' + $gitPre + 'merge(?!\w)(?!-(?:base|tree)\b)'),   'git merge is not allowed for agents (never merge main). Read-only merge-base and merge-tree are allowed.'),
  @('git-destroy',   '(?i)\bgit\b[^;&|\n]*(reset\s+--hard|clean\s+-[a-z]*f|branch\s+-D\b|stash\s+(drop|clear)|filter-branch|update-ref\s+-d|reflog\s+expire|gc\s+--prune|push\s+--force|checkout\s+--\s+\.|restore\s+(--source[^\n]*\s)?\.\s*$)', 'Destructive git operation is not allowed.'),
  @('git-bypass',    '(?i)(--no-verify|--no-gpg-sign|commit\.gpgsign\s*=\s*false|core\.hooksPath)', 'Bypassing git hooks or signing is not allowed.'),
  @('git-add-force', '(?i)\bgit\b[^;&|\n]*\badd\b[^;&|\n]*(\s-f\b|--force)', 'git add --force could stage ignored secrets.'),
  @('git-add-secret',('(?i)\bgit\b[^;&|\n]*\badd\b[^;&|\n]*' + $sensNames), 'Refusing to stage a sensitive file.'),
  @('recursive-del', '(?i)(\brm\s+-[a-z]*r|Remove-Item[^;&|\n]*-Recurse|\brd\s+/s|\brmdir\s+/s|\bdel\s+/[sq]|\brimraf\b|\bshutil\.rmtree\b)', 'Recursive delete is not allowed for agents.'),
  @('firebase-prod', '(?i)\bfirebase(\.cmd)?\b[^;&|\n]*\b(deploy|projects:create|projects:delete|projects:addfirebase|use|login|logout|init|apps:create|functions:delete|functions:secrets|firestore:delete|firestore:indexes|database:remove|hosting:disable|appdistribution:distribute|auth:import|extensions:install)\b', 'Firebase mutating/deploy/auth command is not allowed (no deploy, no project changes, no console changes).'),
  @('firebase-proj', '(?i)\bfirebase(\.cmd)?\b[^;&|\n]*(--project|-P)\s+\S*(prod|production|live)', 'Firebase production project is off limits.'),
  @('gcloud',        '(?i)\b(gcloud|gsutil|bq)(\.cmd)?\b', 'Google Cloud CLI is not allowed (no billing/service changes).'),
  @('read-secret',   ('(?i)\b(cat|type|Get-Content|gc|more|less|head|tail|bat|Select-String|sls|grep|egrep|rg|findstr|cp|copy|Copy-Item|mv|move|Move-Item|curl|wget|Invoke-WebRequest|iwr|Invoke-RestMethod|irm|certutil|base64|xxd|od|strings|jq|python[3]?|node|ruby|perl)\b[^;&|\n]*' + $sensNames), 'Reading, copying or sending sensitive files is not allowed.'),
  @('redir-secret',  ('(?i)<\s*\S*' + $sensNames), 'Redirecting a sensitive file is not allowed.'),
  @('pipe-to-shell', '(?i)\b(curl|wget|iwr|Invoke-WebRequest|irm|Invoke-RestMethod)\b[^\n]*\|\s*(sh|bash|iex|Invoke-Expression|powershell|pwsh|cmd)\b', 'Download-and-execute is not allowed.'),
  @('encoded-cmd',   '(?i)\bpowershell(\.exe)?\b[^|;&\n]*-(enc|encodedcommand)\b', 'Encoded PowerShell commands are not allowed.'),
  @('control-edit',  ('(?i)' + $writeVerb + '[^\n]*(\.claude[\\/](settings|hooks)|scripts[\\/](hooks|quality-gate|check-docs|build-app|test-harness|find-context|lib|update-control|tests)|\.harness[\\/](control-baseline|approvals))'), 'Editing harness controls via shell is not allowed. Controls are changed only by the Product Owner.'),
  @('design-assets', ('(?i)' + $writeVerb + '[^\n]*docs[\\/]design[\\/][^\s"'']*\.(png|jpe?g|webp|gif|mp4)'), 'Original design assets must not be modified.')
)
foreach ($r in $deny) { if ($scan -match $r[1]) { Out-Deny $r[0] $r[2] $cmd } }

# outside-project writes and cd
$projN = ([IO.Path]::GetFullPath($script:Proj)).TrimEnd('\').ToLowerInvariant()
$tempOk = (Join-Path $env:TEMP 'claude').ToLowerInvariant()
if ($scan -match '(?i)\b(cd|Set-Location|pushd|chdir)\s+(\S+)') {
  $t = $Matches[2].Trim('"', "'")
  if ($t -match '^(?:[A-Za-z]:[\\/]|/[A-Za-z]/|~)') {
    $n = $t -replace '^/([A-Za-z])/', '$1:\'
    try { $n = [IO.Path]::GetFullPath(($n -replace '/', '\')).ToLowerInvariant() } catch {}
    if (-not $n.StartsWith($projN) -and -not $n.StartsWith($tempOk)) { Out-Deny 'outside-cd' 'Changing directory outside the project is not allowed.' $cmd }
  }
}
if ($scan -match $writeVerb) {
  foreach ($m in [regex]::Matches($cmd, '(?<![\w])(?:[A-Za-z]:[\\/][^\s"''|;&<>]+|/[A-Za-z]/[^\s"''|;&<>]+)')) {
    $n = $m.Value -replace '^/([A-Za-z])/', '$1:\'
    try { $n = [IO.Path]::GetFullPath(($n -replace '/', '\')).ToLowerInvariant() } catch { continue }
    if (-not $n.StartsWith($projN) -and -not $n.StartsWith($tempOk) -and -not $n.Contains('\.claude\projects\')) {
      Out-Deny 'outside-write' ("Write-like command touches a path outside the project: " + $m.Value) $cmd
    }
  }
}

$ask = @(
  @('flutter-create', '(?i)\bflutter(\.bat)?\b[^;&|\n]*\bcreate\b',            'flutter create needs explicit Human approval (Task Plan not approved yet).'),
  @('pub-change',     '(?i)\b(flutter|dart)(\.bat)?\b[^;&|\n]*\bpub\s+(add|get|upgrade|downgrade|remove)\b', 'Changing dependencies needs approval.'),
  @('git-commit',     '(?i)\bgit\b[^;&|\n]*\bcommit\b',                        'Commit only when the Product Owner asked for it.'),
  @('flutter-build',  '(?i)\bflutter(\.bat)?\b[^;&|\n]*\bbuild\b',             'Build only for tasks that require it.'),
  @('control-baseline', '(?i)update-control-baseline', 'The control baseline is an approved reference; only the Product Owner may regenerate it, never to bypass a failing CONTROL check.'),
  @('git-rewrite',    '(?i)\bgit\b[^;&|\n]*\b(rebase|cherry-pick|revert|tag|branch\s+-m|remote\s+(add|set-url|remove))\b', 'History/remote change needs approval.')
)
foreach ($r in $ask) { if ($scan -match $r[1]) { Out-Ask $r[0] $r[2] } }
exit 0
