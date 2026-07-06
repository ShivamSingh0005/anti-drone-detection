@echo off
echo ═══════════════════════════════════════════════════════════════
echo   STARTING COMPLETE SURVEILLANCE SYSTEM WITH SDR
echo ═══════════════════════════════════════════════════════════════
echo.

echo Starting all services...
echo.

REM Start ML Service
echo [1/5] Starting ML Service (Port 5001)...
start "ML Service" cmd /k "cd /d %~dp0 && python ml_service.py"
timeout /t 2 >nul

REM Start Backend API
echo [2/5] Starting Backend API (Port 5000)...
start "Backend API" cmd /k "cd /d %~dp0 && node server.js"
timeout /t 2 >nul

REM Start Email Server
echo [3/5] Starting Email Server (Port 3000)...
start "Email Server" cmd /k "cd /d %~dp0communication && node server.js"
timeout /t 2 >nul

REM Start SDR Service
echo [4/5] Starting SDR Service (Port 5002)...
start "SDR Service" cmd /k "cd /d %~dp0 && python sdr_service.py"
timeout /t 3 >nul

REM Start Frontend
echo [5/5] Starting Frontend (Port 8080)...
start "Frontend" cmd /k "cd /d %~dp0frontend && python -m http.server 8080"
timeout /t 2 >nul

echo.
echo ═══════════════════════════════════════════════════════════════
echo   ALL SERVICES STARTED!
echo ═══════════════════════════════════════════════════════════════
echo.
echo Services Running:
echo   ✓ ML Service (Port 5001) - YOLO Model
echo   ✓ Backend API (Port 5000) - Main API
echo   ✓ Email Server (Port 3000) - Email Alerts
echo   ✓ SDR Service (Port 5002) - RF Detection
echo   ✓ Frontend (Port 8080) - Web Interface
echo.
echo Opening website in 3 seconds...
timeout /t 3 >nul

start http://localhost:8080

echo.
echo ═══════════════════════════════════════════════════════════════
echo   SYSTEM READY!
echo ═══════════════════════════════════════════════════════════════
echo.
echo Website: http://localhost:8080
echo.
echo Features:
echo   • Visual Threat Detection (YOLO + COCO-SSD)
echo   • RF Signal Detection (SDR)
echo   • Threat Correlation (Visual + RF)
echo   • Email Alerts
echo   • Real-time Monitoring
echo.
echo Press any key to close this window (services will keep running)
pause >nul
