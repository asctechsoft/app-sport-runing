# PO-run patch P7: fewer permission prompts for routine development, protections unchanged.
# Why this exists: settings.json, the hooks, their tests and the control baseline are protected
# (the agent cannot edit them). Review this script and docs/harness/harness-quality-gate.md
# section 10, then run it yourself:
#   powershell -NoProfile -ExecutionPolicy RemoteSigned -File docs/harness/po-apply-p7-permissions.ps1 -ApprovedBy "<your name>"
#
# What it does, in order (any failure restores the backups and stops, baseline untouched):
#   1. backs up settings.json, pretool-bash-guard.ps1, hook-cases.json
#   2. rewrites only the "allow" and "ask" lists of settings.json ("deny" is asserted identical)
#   3. narrows three heuristics in pretool-bash-guard.ps1 (design asset as copy SOURCE, pub get, debug APK build)
#   4. appends regression cases to hook-cases.json (new allow cases AND the cases that must still deny/ask)
#   5. runs scripts/test-harness.ps1; only if it passes, regenerates the approved control baseline
param([Parameter(Mandatory = $true)][string]$ApprovedBy)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$utf8 = New-Object Text.UTF8Encoding($false)
$sp = Join-Path $root '.claude\settings.json'
$bg = Join-Path $root 'scripts\hooks\pretool-bash-guard.ps1'
$hc = Join-Path $root 'scripts\tests\hook-cases.json'
$backup = Join-Path $env:TEMP ('p7-backup-' + (Get-Date -Format 'yyyyMMddHHmmss'))
New-Item -ItemType Directory -Force -Path $backup | Out-Null
foreach ($f in $sp, $bg, $hc) { Copy-Item $f (Join-Path $backup (Split-Path $f -Leaf)) }
function Restore-All { foreach ($f in $sp, $bg, $hc) { Copy-Item (Join-Path $backup (Split-Path $f -Leaf)) $f -Force }; Write-Host "Restored originals from $backup" }

try {
  # ---- 2. settings.json: allow + ask only -------------------------------------------------
  $old = [IO.File]::ReadAllText($sp)
  $oldObj = $old | ConvertFrom-Json
  $allow = @(
    '"Bash(git status*)"', '"Bash(git diff*)"', '"Bash(git log*)"', '"Bash(git show*)"', '"Bash(git branch --show-current)"',
    '"Bash(git check-ignore*)"', '"Bash(git ls-files*)"',
    '"Bash(git add *)"', '"Bash(git restore --staged *)"', '"Bash(git reset -q -- *)"',
    '"Bash(dart format *)"', '"Bash(dart --version)"', '"Bash(dart run build_runner build*)"', '"Bash(dart pub get*)"',
    '"Bash(flutter analyze*)"', '"Bash(flutter test*)"', '"Bash(flutter gen-l10n*)"', '"Bash(flutter pub get*)"', '"Bash(flutter --version*)"',
    '"Bash(flutter build apk --debug*)"',
    '"Bash(powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File scripts/check-docs.ps1*)"',
    '"Bash(powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File scripts/quality-gate.ps1*)"',
    '"Bash(powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File scripts/find-context.ps1*)"',
    '"Bash(powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File scripts/test-harness.ps1*)"',
    '"Bash(powershell -NoProfile -File scripts/check-docs.ps1*)"',
    '"Bash(powershell -NoProfile -File scripts/quality-gate.ps1*)"',
    '"Bash(powershell -NoProfile -File scripts/find-context.ps1*)"',
    '"Bash(powershell -NoProfile -File scripts/test-harness.ps1*)"',
    '"Bash(cd *)"', '"Bash(ls*)"', '"Bash(wc *)"', '"Bash(head *)"', '"Bash(tail *)"', '"Bash(cat *)"', '"Bash(mkdir -p *)"', '"Bash(touch *)"',
    '"Edit(/docs/**)"', '"Edit(/lib/**)"', '"Edit(/test/**)"', '"Edit(/integration_test/**)"', '"Edit(/assets/**)"', '"Edit(/spikes/**)"',
    '"Edit(/l10n.yaml)"', '"Edit(/.harness/reviews/**)"'
  )
  $ask = @(
    '"Bash(git commit*)"', '"Bash(flutter create*)"',
    '"Bash(flutter pub add*)"', '"Bash(flutter pub upgrade*)"', '"Bash(flutter pub downgrade*)"', '"Bash(flutter pub remove*)"',
    '"Bash(dart pub add*)"', '"Bash(dart pub upgrade*)"', '"Bash(dart pub downgrade*)"', '"Bash(dart pub remove*)"',
    '"Bash(flutter build appbundle*)"', '"Bash(flutter build ipa*)"', '"Bash(flutter build apk --release*)"',
    '"Bash(flutter build apk --profile*)"', '"Bash(flutter build apk)"',
    '"Bash(git rebase*)"', '"Bash(git cherry-pick*)"', '"Bash(git tag*)"',
    '"Edit(/.gitignore)"', '"Edit(/pubspec.yaml)"', '"Edit(/analysis_options.yaml)"', '"Edit(/android/**)"'
  )
  $blockRx = '(?s)"allow": \[.*?\n    \],\r?\n    "ask": \[.*?\n    \],'
  if ($old -notmatch $blockRx) { throw 'settings.json: allow/ask block not found (already patched?)' }
  $nl = "`n"
  $newBlock = '"allow": [' + $nl + '      ' + ($allow -join (',' + $nl + '      ')) + $nl + '    ],' + $nl + '    "ask": [' + $nl + '      ' + ($ask -join (',' + $nl + '      ')) + $nl + '    ],'
  $new = [regex]::Replace($old, $blockRx, { param($m) $newBlock })
  $newObj = $new | ConvertFrom-Json                       # must still parse
  # protections must be exactly as before
  if ((($oldObj.permissions.deny) -join '|') -ne (($newObj.permissions.deny) -join '|')) { throw 'deny list changed: refusing' }
  if ($newObj.permissions.defaultMode -ne 'default') { throw 'defaultMode changed: refusing' }
  if ($new -match 'bypassPermissions|dangerously') { throw 'bypass setting present: refusing' }
  foreach ($a in @($newObj.permissions.allow)) {
    if ($a -match '^Bash\(\*\)$|^Bash\(powershell(\.exe)?\*\)$|^Bash\(python|^Bash\(node|^Bash\(git (push|merge|reset --hard|clean)|^Bash\(rm|^Bash\(firebase|^Edit\(/(\.claude|scripts|\.harness/(control|approvals))') { throw "unsafe allow entry: $a" }
  }
  [IO.File]::WriteAllText($sp, $new, $utf8)
  [void](Get-Content $sp -Raw | ConvertFrom-Json)

  # ---- 3. pretool-bash-guard.ps1: three narrow, tested relaxations -------------------------
  $g = [IO.File]::ReadAllText($bg)
  # 3a. a design asset used as the SOURCE of a copy to a non-design destination is a read
  $anchor = '$scan = [regex]::Replace($scan, ''\d?>&\d|\d?>>?\s*(\$null|/dev/null|nul)\b'', '''')'
  if (-not $g.Contains($anchor)) { throw 'bash-guard: scan anchor not found (already patched?)' }
  $copySrc = $anchor + "`n" + '# copying FROM docs/design to a non-design destination only reads the original; every other design write stays denied' + "`n" +
    '$scan = [regex]::Replace($scan, ''(?i)\b(cp|copy|Copy-Item)\s+(-\S+\s+)*\S*docs[\\/]design[\\/]\S+\s+(?!\S*docs[\\/]design)(\S+)'', ''$1 SRC $3'')'
  $g = $g.Replace($anchor, $copySrc)
  # 3b. pub get resolves what pubspec already lists; add/upgrade/downgrade/remove still ask
  $pubOld = 'pub\s+(add|get|upgrade|downgrade|remove)\b'
  if (-not $g.Contains($pubOld)) { throw 'bash-guard: pub rule not found' }
  $g = $g.Replace($pubOld, 'pub\s+(add|upgrade|downgrade|remove)\b')
  # 3c. only `flutter build apk --debug` (no --release/--profile) skips the prompt
  $buildOld = '''(?i)\bflutter(\.bat)?\b[^;&|\n]*\bbuild\b'''
  if (-not $g.Contains($buildOld)) { throw 'bash-guard: build rule not found' }
  $buildNew = '''(?i)\bflutter(\.bat)?\b(?![^;&|\n]*\bbuild\s+apk\b(?=[^;&|\n]*--debug\b)(?![^;&|\n]*--(?:release|profile)\b))[^;&|\n]*\bbuild\b'''
  $g = $g.Replace($buildOld, $buildNew)
  [IO.File]::WriteAllText($bg, $g, $utf8)

  # ---- 4. regression cases ----------------------------------------------------------------
  $cases = @(
    ' {"name":"P7 bash: copy FROM design to assets allowed","hook":"bash","expect":"allow","input":{"tool_name":"Bash","tool_input":{"command":"cp docs/design/img_logo.png assets/images/img_logo.png"}}},',
    ' {"name":"P7 bash: copy design to design denied","hook":"bash","expect":"deny","input":{"tool_name":"Bash","tool_input":{"command":"cp docs/design/a.png docs/design/b.png"}}},',
    ' {"name":"P7 bash: move a design asset denied","hook":"bash","expect":"deny","input":{"tool_name":"Bash","tool_input":{"command":"mv docs/design/img_logo.png assets/images/x.png"}}},',
    ' {"name":"P7 bash: delete a design asset denied","hook":"bash","expect":"deny","input":{"tool_name":"Bash","tool_input":{"command":"rm docs/design/img_logo.png"}}},',
    ' {"name":"P7 bash: copy from design then overwrite another design file denied","hook":"bash","expect":"deny","input":{"tool_name":"Bash","tool_input":{"command":"cp docs/design/a.png assets/x.png && echo hi > docs/design/b.mp4"}}},',
    ' {"name":"P7 bash: flutter pub get allowed","hook":"bash","expect":"allow","input":{"tool_name":"Bash","tool_input":{"command":"flutter pub get"}}},',
    ' {"name":"P7 bash: flutter pub upgrade asks","hook":"bash","expect":"ask","input":{"tool_name":"Bash","tool_input":{"command":"flutter pub upgrade"}}},',
    ' {"name":"P7 bash: dart pub remove asks","hook":"bash","expect":"ask","input":{"tool_name":"Bash","tool_input":{"command":"dart pub remove drift"}}},',
    ' {"name":"P7 bash: build_runner allowed","hook":"bash","expect":"allow","input":{"tool_name":"Bash","tool_input":{"command":"dart run build_runner build --delete-conflicting-outputs"}}},',
    ' {"name":"P7 bash: gen-l10n allowed","hook":"bash","expect":"allow","input":{"tool_name":"Bash","tool_input":{"command":"flutter gen-l10n"}}},',
    ' {"name":"P7 bash: debug apk build allowed","hook":"bash","expect":"allow","input":{"tool_name":"Bash","tool_input":{"command":"flutter build apk --debug"}}},',
    ' {"name":"P7 bash: release apk build asks","hook":"bash","expect":"ask","input":{"tool_name":"Bash","tool_input":{"command":"flutter build apk --release"}}},',
    ' {"name":"P7 bash: bare apk build (defaults to release) asks","hook":"bash","expect":"ask","input":{"tool_name":"Bash","tool_input":{"command":"flutter build apk"}}},',
    ' {"name":"P7 bash: profile apk build asks","hook":"bash","expect":"ask","input":{"tool_name":"Bash","tool_input":{"command":"flutter build apk --profile"}}},',
    ' {"name":"P7 bash: debug plus release flags asks","hook":"bash","expect":"ask","input":{"tool_name":"Bash","tool_input":{"command":"flutter build apk --debug --release"}}},',
    ' {"name":"P7 bash: appbundle build asks","hook":"bash","expect":"ask","input":{"tool_name":"Bash","tool_input":{"command":"flutter build appbundle"}}},',
    ' {"name":"P7 bash: git add of source allowed","hook":"bash","expect":"allow","input":{"tool_name":"Bash","tool_input":{"command":"git add lib test pubspec.yaml"}}},',
    ' {"name":"P7 bash: git add --force still denied","hook":"bash","expect":"deny","input":{"tool_name":"Bash","tool_input":{"command":"git add --force lib/a.dart"}}},',
    ' {"name":"P7 bash: git add of keystore still denied","hook":"bash","expect":"deny","input":{"tool_name":"Bash","tool_input":{"command":"git add android/app/upload.jks"}}},',
    ' {"name":"P7 bash: git push still denied","hook":"bash","expect":"deny","input":{"tool_name":"Bash","tool_input":{"command":"git push"}}},',
    ' {"name":"P7 bash: cat of env file still denied","hook":"bash","expect":"deny","input":{"tool_name":"Bash","tool_input":{"command":"cat .env"}}},',
    ' {"name":"P7 bash: writing the control baseline via shell still denied","hook":"bash","expect":"deny","input":{"tool_name":"Bash","tool_input":{"command":"mkdir -p x && echo y > .harness/control-baseline.json"}}},',
    ' {"name":"P7 file: edit spike code allowed","hook":"file","expect":"allow","input":{"tool_name":"Write","tool_input":{"file_path":"@PROJ@\\spikes\\gps_spike\\lib\\main.dart"}}},',
    ' {"name":"P7 file: edit settings still denied","hook":"file","expect":"deny","input":{"tool_name":"Edit","tool_input":{"file_path":"@PROJ@\\.claude\\settings.json"}}},'
  )
  $lines = Get-Content $hc
  $out = New-Object System.Collections.ArrayList
  $idx = 0; for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i].Trim() -eq ']') { $idx = $i } }
  if ($idx -eq 0) { throw 'hook-cases.json: closing bracket not found' }
  for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($i -eq $idx) {
      # previous last case needs a trailing comma
      $last = $out.Count - 1; if (-not $out[$last].TrimEnd().EndsWith(',')) { $out[$last] = $out[$last].TrimEnd() + ',' }
      for ($k = 0; $k -lt $cases.Count; $k++) { $c = $cases[$k]; if ($k -eq $cases.Count - 1) { $c = $c.TrimEnd(',') }; [void]$out.Add($c) }
    }
    [void]$out.Add($lines[$i])
  }
  [IO.File]::WriteAllText($hc, (($out -join "`n") + "`n"), $utf8)
  [void](Get-Content $hc -Raw | ConvertFrom-Json)

  # ---- 5. tests, then baseline ------------------------------------------------------------
  & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $root 'scripts\test-harness.ps1')
  if ($LASTEXITCODE -ne 0) { throw 'test-harness FAILED' }
} catch {
  Write-Host ('P7 NOT applied: ' + $_.Exception.Message)
  Restore-All
  exit 1
}
& powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $root 'scripts\update-control-baseline.ps1') -ApprovedBy $ApprovedBy -Reason 'P7 permissions tuning applied (docs/harness section 10)'
exit $LASTEXITCODE
