@echo off
cd /d "%~dp0"

echo Starting Flask Server...
start "" cmd /k "python main.py"

timeout /t 5 /nobreak

echo Opening Browser in Chrome...

REM Try common Chrome locations
if exist "C:\Program Files\Google\Chrome\Application\chrome.exe" (
    start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" http://127.0.0.1:5000
) else if exist "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe" (
    start "" "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe" http://127.0.0.1:5000
) else if exist "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe" (
    start "" "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe" http://127.0.0.1:5000
) else (
    echo Chrome not found. Opening with default browser...
    start http://127.0.0.1:5000
)

exit
