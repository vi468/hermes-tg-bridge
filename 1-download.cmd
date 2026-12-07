@echo off
rem Downloads mihomo into this folder (run once).
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0download-mihomo.ps1"
echo.
pause
