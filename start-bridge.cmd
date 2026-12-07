@echo off
rem Runs mihomo and restarts it if it ever exits. Keep this window open,
rem or use run-hidden.vbs / install-autostart.cmd to keep it out of sight.
cd /d "%~dp0"
if not exist "mihomo.exe" (
    echo mihomo.exe is missing - run 1-download.cmd first.
    pause
    exit /b 1
)

:loop
echo [%date% %time%] start mihomo >> bridge.log
mihomo.exe -d "%~dp0" >> bridge.log 2>&1
echo [%date% %time%] mihomo exited, restart in 5s >> bridge.log
timeout /t 5 /nobreak >nul
goto loop
