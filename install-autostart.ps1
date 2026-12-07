# Puts a shortcut into the user's Startup folder - no admin rights, no Task Scheduler.
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$startup = [Environment]::GetFolderPath('Startup')
$lnkPath = Join-Path $startup 'HermesTGbridge.lnk'

$ws = New-Object -ComObject WScript.Shell
$lnk = $ws.CreateShortcut($lnkPath)
$lnk.TargetPath = 'wscript.exe'
$lnk.Arguments = '"' + (Join-Path $root 'run-hidden.vbs') + '"'
$lnk.WorkingDirectory = $root
$lnk.WindowStyle = 7
$lnk.Description = 'Local proxy for the Hermes Telegram bot'
$lnk.Save()

Write-Host "Autostart installed: $lnkPath"
Write-Host 'It starts at the next sign-in. To start it right now, double-click run-hidden.vbs.'
