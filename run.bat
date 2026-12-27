@echo off
cd /d "%~dp0"
echo Starting portfolio server...
set PY=
py --version >nul 2>nul && set PY=py
if not defined PY python --version >nul 2>nul && set PY=python
if not defined PY goto nopython
echo Using %PY%
echo Step 1 of 2: installing Flask. The first time can take 1-2 minutes, please wait...
%PY% -m pip install --disable-pip-version-check -r server\requirements.txt
if errorlevel 1 goto pipfail
echo.
echo Step 2 of 2: starting the server. Keep this window open.
echo Open http://localhost:5000 in your browser if it does not open by itself.
start "" cmd /c "timeout /t 3 >nul & start http://localhost:5000"
%PY% server\app.py
echo.
echo The server stopped. Read any error above.
pause
exit /b
:pipfail
echo Installing Flask failed. Check your internet connection and run this file again.
pause
exit /b
:nopython
echo Python was not found. Install it from https://www.python.org/downloads/ and tick Add python.exe to PATH.
start https://www.python.org/downloads/
pause
