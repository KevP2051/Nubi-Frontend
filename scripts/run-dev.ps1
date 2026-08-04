# Reliable dev launcher for Nubi on a physical Android device (or emulator).
#
# The backend runs in WSL and the phone reaches it through an `adb reverse`
# tunnel over USB. That tunnel dies on every reconnect/reboot, which is the
# usual cause of "can't connect to the server". This script re-establishes it
# every run, then launches the app — so the connection is never stale.
#
# Usage:  ./scripts/run-dev.ps1
# From anywhere:  powershell -File scripts/run-dev.ps1

$ErrorActionPreference = 'Stop'

# Locate adb (not on PATH by default).
$adb = @(
  "$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe",
  "$env:ANDROID_HOME\platform-tools\adb.exe",
  "$env:ANDROID_SDK_ROOT\platform-tools\adb.exe"
) | Where-Object { $_ -and (Test-Path $_) } | Select-Object -First 1

if (-not $adb) { Write-Error "adb.exe not found. Set ANDROID_HOME or install platform-tools."; exit 1 }

# Is any device connected?
$devices = & $adb devices | Select-String "`tdevice$"
if (-not $devices) { Write-Error "No Android device/emulator connected. Plug in the phone (USB debugging on) and retry."; exit 1 }

# (Re)establish the reverse tunnel: phone's localhost:8080 -> host:8080 -> WSL backend.
& $adb reverse tcp:8080 tcp:8080 | Out-Null
Write-Host "adb reverse active:" -ForegroundColor Green
& $adb reverse --list

# Quick backend reachability check from the host (401 = up, needs login).
try {
  Invoke-WebRequest -Uri "http://localhost:8080/api/v1" -TimeoutSec 5 -UseBasicParsing | Out-Null
  Write-Host "Backend: reachable" -ForegroundColor Green
} catch {
  if ($_.Exception.Response) { Write-Host "Backend: reachable (HTTP $([int]$_.Exception.Response.StatusCode))" -ForegroundColor Green }
  else { Write-Warning "Backend not answering on localhost:8080 - is it running in WSL?" }
}

# The app's dev default is already http://localhost:8080/api/v1, so no --dart-define needed.
flutter run
