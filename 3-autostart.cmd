@echo off
rem Adds the bridge to autostart (shortcut in the Startup folder).
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-autostart.ps1"
echo.
pause
