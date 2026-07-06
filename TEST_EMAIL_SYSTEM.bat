@echo off
echo ═══════════════════════════════════════════════════════════════
echo   EMAIL SYSTEM TEST UTILITY
echo ═══════════════════════════════════════════════════════════════
echo.

echo [1/3] Checking if email server is running...
curl -s http://localhost:3000/api/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Email server is running on port 3000
) else (
    echo ✗ Email server is NOT running!
    echo.
    echo Please start it with:
    echo   cd edge_system/communication
    echo   node server.js
    echo.
    pause
    exit /b 1
)

echo.
echo [2/3] Checking if frontend is running...
curl -s http://localhost:8080 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Frontend is running on port 8080
) else (
    echo ✗ Frontend is NOT running!
    echo.
    echo Please start it with:
    echo   cd edge_system/frontend
    echo   python -m http.server 8080
    echo.
    pause
    exit /b 1
)

echo.
echo [3/3] Opening test pages...
echo.
echo Opening simple email test page...
start http://localhost:8080/test-email-simple.html
timeout /t 2 >nul

echo Opening main website...
start http://localhost:8080
timeout /t 2 >nul

echo.
echo ═══════════════════════════════════════════════════════════════
echo   INSTRUCTIONS:
echo ═══════════════════════════════════════════════════════════════
echo.
echo 1. First test the SIMPLE page:
echo    - Enter your email
echo    - Click "Send Test Email"
echo    - Check your inbox
echo.
echo 2. Then test the MAIN website:
echo    - Press F12 to open console
echo    - Click "Set Email Address"
echo    - Click "Test Email Alert"
echo    - Watch console for logs
echo.
echo 3. IMPORTANT: If main website doesn't work:
echo    - Press Ctrl+F5 to hard refresh
echo    - This loads the updated code
echo.
echo ═══════════════════════════════════════════════════════════════
echo.
pause
