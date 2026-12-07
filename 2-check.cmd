@echo off
rem Quick check: is the local proxy alive and does it reach Telegram?
cd /d "%~dp0"
echo Checking 127.0.0.1:1091 ...
echo.

echo [1] api.telegram.org
curl -s -o NUL -w "    HTTP %%{http_code} in %%{time_total}s" --max-time 25 -x http://127.0.0.1:1091 https://api.telegram.org
echo.
echo.

echo [2] t.me web preview
curl -s -o NUL -w "    HTTP %%{http_code} in %%{time_total}s" --max-time 25 -x http://127.0.0.1:1091 https://t.me/
echo.
echo.

echo [3] exit IP through the bridge:
curl -s --max-time 25 -x http://127.0.0.1:1091 https://api.ipify.org
echo.
echo.

echo 302 or 401 on line [1] and a foreign IP on [3] mean the bridge works.
echo 000 means nothing is answering: run start-bridge.cmd and look at bridge.log.
echo.
pause
