@echo off
echo ========================================
echo Starting Threat Detection System
echo With Trained 4-Class YOLO Model
echo ========================================
echo.

echo [1/3] Starting ML Detection Service...
start "ML Service" cmd /k "cd /d %~dp0 && python ml_service.py"
timeout /t 3 /nobreak >nul

echo [2/3] Starting Backend API...
start "Backend API" cmd /k "cd /d %~dp0 && node server.js"
timeout /t 2 /nobreak >nul

echo [3/3] Starting Frontend Server...
start "Frontend" cmd /k "cd /d %~dp0\frontend && python -m http.server 8080"
timeout /t 2 /nobreak >nul

echo.
echo ========================================
echo System Started Successfully!
echo ========================================
echo.
echo ML Service:  http://localhost:5001
echo Backend API: http://localhost:5000
echo Frontend:    http://localhost:8080
echo.
echo Opening browser...
timeout /t 2 /nobreak >nul
start http://localhost:8080
echo.
echo Press any key to stop all servers...
pause >nul

echo.
echo Stopping servers...
taskkill /FI "WINDOWTITLE eq ML Service*" /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq Backend API*" /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq Frontend*" /F >nul 2>&1
echo All servers stopped.
pause
