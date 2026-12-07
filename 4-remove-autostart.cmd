@echo off
rem Removes the autostart shortcut. Does not touch the running bridge.
set "LNK=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\HermesTGbridge.lnk"
if exist "%LNK%" (
    del "%LNK%"
    echo Autostart removed.
) else (
    echo No autostart shortcut found - nothing to remove.
)
echo.
pause
