# Frees memory on a rooted LG webOS TV, over SSH. Undo: Undo.bat
# Interactive:      .\debloat-tv.ps1
# Preview only:     .\debloat-tv.ps1 -Tv 192.168.1.50 -Simulate
# No questions:     .\debloat-tv.ps1 -Tv 192.168.1.50 -CloseBackground -Preload netflix,amazon -Keep com.spotify.app -Remove ui30
# What it did:      .\debloat-tv.ps1 -Tv 192.168.1.50 -Status
# Undo:             .\debloat-tv.ps1 -Tv 192.168.1.50 -Undo
param([string]$Tv, [string]$Key, [switch]$Simulate, [switch]$Status, [switch]$Undo,
  [switch]$CloseBackground, [string]$Preload, [string]$Keep, [string]$Remove)
$ErrorActionPreference = 'Stop'
$hook = '/var/lib/webosbrew/init.d/60-debloat-lg-tv'
$system = '^(com\.webos|com\.lge|com\.palm|org\.webosbrew|com\.cleanyourtv)\.'

function Stop-Pack($m) { Write-Host "`n$m" -ForegroundColor Red; exit 1 }
function Split-Ids($s) {
  $ids = @($s -split '[,\s]+' | Where-Object { $_ })
  $bad = @($ids | Where-Object { $_ -notmatch '^[A-Za-z0-9._-]+$' })
  if ($bad.Count) { Stop-Pack "Not an app ID: $($bad -join ', ')" }
  return $ids
}
$wantPreload = @(Split-Ids $Preload); $wantKeep = @(Split-Ids $Keep); $wantRemove = @(Split-Ids $Remove)
$auto = [bool]($CloseBackground -or $wantPreload.Count -or $wantKeep.Count -or $wantRemove.Count)
function Confirm-Step($m, [bool]$chosen) {
  if ($auto) { return $chosen }
  return ((Read-Host "$m [y/n]") -match '^\s*[yd]')   # d = "da" (Romanian)
}

if (-not (Get-Command ssh -ErrorAction SilentlyContinue)) { Stop-Pack 'ssh is missing. In Windows: Settings > System > Optional features > OpenSSH Client.' }
if (-not $Tv) { $Tv = Read-Host 'IP address of the TV (TV Settings > Network)' }
if ($Tv -notmatch '^[A-Za-z0-9][A-Za-z0-9.-]*$') { Stop-Pack 'That is not an IP address or a host name.' }
$ErrorActionPreference = 'Continue'   # ssh writes normal messages to stderr
[Console]::OutputEncoding = New-Object Text.UTF8Encoding $false
$sshArgs = @('-n', '-o', 'ConnectTimeout=10', '-o', 'StrictHostKeyChecking=accept-new', '-o', 'LogLevel=ERROR')
if ($Key) { $sshArgs += '-i', $Key }

# base64: quotes and line endings reach the TV exactly as written here
function Invoke-Tv([string]$script) {
  $b = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes(($script -replace "`r", '')))
  $out = @(& ssh @sshArgs "root@$Tv" "echo $b | base64 -d | sh")
  if ($LASTEXITCODE -eq 255) { Stop-Pack "Cannot connect to $Tv. Is the TV on, and SSH Server on in Homebrew Channel > Settings?" }
  return $out
}

$read = @'
[ "$(id -u)" = 0 ] && [ -d /var/lib/webosbrew ] && command -v luna-send >/dev/null || { echo NOROOT; exit; }
q() { echo "@$1 $(luna-send -n 1 -w 8000 "$2" "$3" </dev/null 2>/dev/null | tr -d '\n')"; }
q info luna://com.webos.service.tv.systemproperty/getSystemInfo '{"keys":["modelName","firmwareVersion","sdkVersion"]}'
q apps luna://com.webos.applicationManager/listApps '{}'
q running luna://com.webos.applicationManager/running '{}'
q policy luna://com.webos.service.preloadmanager/getPreloadPolicy '{}'
echo "@mem $(awk '/^MemTotal|^MemAvailable/ {printf "%d ", $2/1024}' /proc/meminfo)"
[ -d /media/developer/cleanyourtv ] && echo '@cleanyourtv 1'
grep -E '^(CLOSE|KEEP|PRELOAD|REMOVED)=' HOOK 2>/dev/null | sed 's/^/@/; s/=/ /; s/"//g'
p=$(cat /tmp/debloat-lg-tv.pid 2>/dev/null); [ -n "$p" ] && grep -qs debloat-lg-tv /proc/$p/cmdline && echo '@active 1'
tail -n 15 /tmp/debloat-lg-tv.log 2>/dev/null | sed 's/^/@log /'
exit 0
'@.Replace('HOOK', $hook)

function Read-Tv {
  $t = @{ log = @() }
  foreach ($l in (Invoke-Tv $read)) {
    if ($l -eq 'NOROOT') { Stop-Pack 'This TV is not rooted, or Homebrew Channel is missing. See README.md, Prerequisites.' }
    if ($l -match '^@(\w+) ?(.*)$') { if ($Matches[1] -eq 'log') { $t.log += $Matches[2] } else { $t[$Matches[1]] = $Matches[2].Trim() } }
  }
  foreach ($k in 'info', 'apps', 'running', 'policy') { try { $t[$k] = $t[$k] | ConvertFrom-Json } catch { $t[$k] = $null } }
  if (-not $t.apps.apps -or -not $t.running.returnValue) { Stop-Pack 'The TV did not answer with its app list. Nothing was changed.' }
  return $t
}

if ($Undo) {
  $out = @(Invoke-Tv "[ -f $hook ] && sh $hook undo || echo 'Nothing to undo on this TV.'")
  if ($out -match 'UNDO FAILED') { Stop-Pack ($out -join "`n") }
  $out | ForEach-Object { Write-Host $_ }
  exit 0
}

$t = Read-Tv
$title = @{}; foreach ($a in $t.apps.apps) { $title[$a.id] = $a.title }
$total, $free = $t.mem -split ' '
Write-Host "TV: $($t.info.modelName), webOS $($t.info.sdkVersion), firmware $($t.info.firmwareVersion)"
Write-Host "Memory: $free MB available of $total MB"

# apps this tool may close: not from LG, Homebrew or CleanYourTV
$systemApps = @($t.apps.apps | Where-Object { $_.systemApp -and $_.id -notmatch $system } | ForEach-Object { $_.id })
$oldKeep = @($t.KEEP -split ' ' | Where-Object { $_ }); $oldPreload = @($t.PRELOAD -split ' ' | Where-Object { $_ }); $oldRemoved = @($t.REMOVED -split ' ' | Where-Object { $_ })
$open = @($t.running.running | ForEach-Object { $_.id } | Where-Object { $_ -notmatch $system -and ($systemApps + $oldKeep) -notcontains $_ } | Select-Object -Unique)
$preloaded = @($t.policy.applications | Where-Object { $_.isEnabled -and $_.isAllowed -and -not @($_.extPolicy).Count -and $title.ContainsKey($_.id) -and
    $_.id -notmatch '^com\.webos\.app\.(home|hdmi|livetv|livemenu)' })
$removable = @($t.apps.apps | Where-Object { $_.removable -and -not $_.systemApp -and $_.id -notmatch $system })
function Show($id) { "$($title[$id]) ($id)" }

if ($Status) {
  Write-Host "Script on the TV: $(if ($t.active) { 'running' } elseif ($t.ContainsKey('CLOSE')) { 'installed, not running' } else { 'not installed' })"
  if ($t.ContainsKey('CLOSE')) {
    Write-Host "Closes background apps: $(if ($t.CLOSE -eq '1') { 'yes' } else { 'no' })   Never closes: $($oldKeep -join ', ')"
    Write-Host "Preload off: $(($oldPreload -replace ':.*') -join ', ')   Removed: $($oldRemoved -join ', ')"
    $t.log | ForEach-Object { Write-Host "  $_" }
  }
  exit 0
}
if ($t.cleanyourtv) { Write-Host 'CleanYourTV is installed. Preload choices made there stay in charge: change those apps in CleanYourTV.' -ForegroundColor Yellow }

if ($Simulate) {
  Write-Host "`nSIMULATION: nothing is changed."
  Write-Host "`nOpen now. Those left in the background would be closed after 5 to 10 minutes:"
  $open | ForEach-Object { Write-Host "  $(Show $_)" }
  Write-Host "`nLG starts these by itself, in the background. You can turn that off:"
  $preloaded | ForEach-Object { Write-Host "  $(Show $_.id), $($_.requiredMemory) MB according to LG" }
  Write-Host "`nApps you can uninstall:"
  $removable | ForEach-Object { Write-Host "  $(Show $_.id)" }
  exit 0
}

$missing = @($wantPreload | Where-Object { $preloaded.id -notcontains $_ -and ($oldPreload -replace ':.*') -notcontains $_ }) + @($wantRemove | Where-Object { $removable.id -notcontains $_ })
if ($missing.Count) { Write-Host "Skipped (not on this TV, already off, or not removable): $($missing -join ', ')" -ForegroundColor Yellow }

$close = (Confirm-Step "`nClose apps left in the background for 5 to 10 minutes?" $CloseBackground) -or $t.CLOSE -eq '1'
if ($close -and -not $auto) { $wantKeep = @(Split-Ids (Read-Host 'IDs of apps that must stay open, for example a music app (Enter for none)')) }
$chosen = @($preloaded | Where-Object { Confirm-Step "Stop LG from starting $(Show $_.id) in the background?" ($wantPreload -contains $_.id) })
$gone = @()
if ($auto) { $gone = @($removable | Where-Object { $wantRemove -contains $_.id }) }
elseif (Confirm-Step 'Choose apps to uninstall? Undo cannot bring them back: you reinstall them from LG Content Store and sign in again.' $false) {
  $gone = @($removable | Where-Object { Confirm-Step "  Uninstall $(Show $_.id)?" $false })
}

$new = @($chosen | ForEach-Object { "$($_.id):$($_.preloadMode):$($_.preloadType)" })
if (@($new | Where-Object { $_ -notmatch '^[A-Za-z0-9._-]+:[a-z-]+:[a-z]+$' }).Count) { Stop-Pack 'Unexpected preload values on this TV. Nothing was changed.' }

$removed = @()
foreach ($a in $gone) {
  $id = $a.id
  $r = Invoke-Tv @"
luna-send -n 30 -w 90000 luna://com.webos.appInstallService/remove '{"id":"$id","subscribe":true}' </dev/null 2>/dev/null | grep -m1 -i -e removed -e fail -e errorText >/dev/null
for i in 1 2 3 4 5 6 7 8 9 10 11 12; do
  i=`$(luna-send -n 1 -w 5000 luna://com.webos.applicationManager/getAppInfo '{"id":"$id"}' </dev/null)
  case "`$i" in *'"returnValue":false'*) echo GONE; exit ;; esac
  sleep 5
done
"@
  if ($r -contains 'GONE') { $removed += $id; Write-Host "  uninstalled: $(Show $id)" -ForegroundColor Green }
  else { Write-Host "  still there: $(Show $id)" -ForegroundColor Yellow }
}

if ($close -or $new.Count -or $oldPreload.Count) {
  $set = @{
    CLOSE = [int]$close
    KEEP = '"' + (@($oldKeep + $wantKeep + $systemApps | Select-Object -Unique) -join ' ') + '"'
    PRELOAD = '"' + (@($oldPreload + $new | Select-Object -Unique) -join ' ') + '"'
    REMOVED = '"' + (@($oldRemoved + $removed | Select-Object -Unique) -join ' ') + '"'
  }
  $body = [IO.File]::ReadAllText("$PSScriptRoot\tv\60-debloat-lg-tv") -replace "`r", ''
  foreach ($k in $set.Keys) { $body = $body -replace "(?m)^$k=.*$", "$k=$($set[$k])" }
  $b = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($body))
  # the old values are in the file, so they are on the TV before anything changes
  $r = Invoke-Tv @"
mkdir -p /var/lib/webosbrew/init.d
echo $b | base64 -d > /var/lib/webosbrew/debloat-lg-tv.new && sh -n /var/lib/webosbrew/debloat-lg-tv.new && chmod 755 /var/lib/webosbrew/debloat-lg-tv.new && mv /var/lib/webosbrew/debloat-lg-tv.new $hook && sh $hook && sleep 8 && echo INSTALLED
"@
  if ($r -notcontains 'INSTALLED') { Stop-Pack 'Could not put the script on the TV.' }
  $t = Read-Tv
  if (-not $t.active) { Stop-Pack 'The script is on the TV, but it is not running. Run Undo.bat, then try again.' }
  if ($close) { Write-Host '  background apps will be closed' -ForegroundColor Green }
  foreach ($c in $chosen) {
    if (@($t.policy.applications | Where-Object { $_.id -eq $c.id -and -not $_.isEnabled }).Count) { Write-Host "  preload off: $(Show $c.id)" -ForegroundColor Green }
    else { Write-Host "  not off yet: $(Show $c.id). Check again with -Status in 5 minutes." -ForegroundColor Yellow }
  }
}
Write-Host "`nDone. Undo.bat puts back everything except uninstalled apps." -ForegroundColor Green
