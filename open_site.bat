@echo off
cd /d "%~dp0"
set PY=
py --version >nul 2>nul && set PY=py
if not defined PY python --version >nul 2>nul && set PY=python
if not defined PY goto nopython
echo Opening the portfolio at http://localhost:8000
echo Keep this window open while you use the site. Close it to stop.
start "" cmd /c "timeout /t 2 >nul & start http://localhost:8000"
%PY% -m http.server 8000 --bind 127.0.0.1
pause
exit /b
:nopython
echo Python was not found. Install it from https://www.python.org/downloads/ and tick Add python.exe to PATH.
start https://www.python.org/downloads/
pause
