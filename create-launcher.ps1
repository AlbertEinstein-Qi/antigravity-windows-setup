[CmdletBinding()]
param(
    [ValidateRange(1,65535)][int]$Port = 10808,
    [string]$ExePath = "$env:LOCALAPPDATA\Programs\antigravity\Antigravity.exe",
    [switch]$Replace
)
$ErrorActionPreference = 'Stop'
if ($env:OS -ne 'Windows_NT') { throw 'Windows only.' }
if (-not (Test-Path -LiteralPath $ExePath -PathType Leaf)) {
    throw 'Antigravity.exe not found. Verify the Start menu shortcut target and pass -ExePath.'
}
$exe = (Get-Item -LiteralPath $ExePath).FullName
if ([IO.Path]::GetExtension($exe) -ine '.exe') { throw 'ExePath must point to an executable.' }
$desktop = [Environment]::GetFolderPath('DesktopDirectory')
if (-not (Test-Path -LiteralPath $desktop -PathType Container)) { throw 'Desktop folder not found.' }
$folder = Join-Path $env:LOCALAPPDATA 'Antigravity-ProxyLauncher'
$bat = Join-Path $folder 'launch.cmd'
$shortcut = Join-Path $desktop 'Antigravity (Proxy).lnk'
# CMD expands percent signs even in quoted arguments. Reject such paths rather than mislaunch.
if (($exe + $bat) -match '[%\r\n]') { throw 'Paths containing percent signs or line breaks are not supported.' }
if (-not $Replace -and ((Test-Path -LiteralPath $bat) -or (Test-Path -LiteralPath $shortcut))) {
    throw 'Launcher or shortcut already exists. Review it before using -Replace.'
}
$proxy = "http://127.0.0.1:$Port"
$body = @"
@echo off
setlocal DisableDelayedExpansion
set "HTTP_PROXY=$proxy"
set "HTTPS_PROXY=$proxy"
set "ALL_PROXY=$proxy"
set "NO_PROXY=localhost,127.0.0.1,::1"
set "AG_EXE=%~1"
if not defined AG_EXE (
  echo Start this launcher using the desktop shortcut.
  pause
  exit /b 1
)
if not exist "%AG_EXE%" (
  echo Antigravity executable not found.
  pause
  exit /b 1
)
start "" "%AG_EXE%" --proxy-server="$proxy"
exit /b
"@
New-Item -Path $folder -ItemType Directory -Force | Out-Null
# The generated CMD is ASCII; Unicode executable paths are supplied by the shortcut.
Set-Content -LiteralPath $bat -Value $body -Encoding ASCII
$ws = New-Object -ComObject WScript.Shell
$link = $ws.CreateShortcut($shortcut)
$link.TargetPath = Join-Path $env:WINDIR 'System32\cmd.exe'
$link.Arguments = '/d /v:off /c ""' + $bat + '" "' + $exe + '""'
$link.IconLocation = "$exe,0"
$link.WorkingDirectory = Split-Path -Parent $exe
$link.WindowStyle = 7
$link.Description = 'Google Antigravity - application proxy launcher'
$link.Save()
$check = $ws.CreateShortcut($shortcut)
if (-not (Test-Path -LiteralPath $shortcut -PathType Leaf) -or $check.Arguments -ne $link.Arguments) {
    throw 'Shortcut verification failed.'
}
Write-Host "Created: $shortcut"
Write-Host "Launcher: $bat"
Write-Host "Proxy: $proxy"
Write-Host 'Exit existing Antigravity processes before launching. Test a real model response with TUN off.'
