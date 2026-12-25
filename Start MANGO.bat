@echo off
cd /d "%~dp0"
echo ==================================
echo    MANGO SOCIAL - Starting...
echo ==================================
start "" /B cmd /c "timeout /t 3 /nobreak >nul & start "" http://localhost:3000"
call npm start
pause
