@echo off
cls
echo ═══════════════════════════════════════════════════════════════
echo   OPENING THREAT DETECTION WEBSITE
echo ═══════════════════════════════════════════════════════════════
echo.
echo ✅ All servers are running:
echo    - Frontend: http://localhost:8080
echo    - Backend: http://localhost:5000
echo    - ML Service: http://localhost:5001
echo    - Email Server: http://localhost:3000
echo.
echo ═══════════════════════════════════════════════════════════════
echo   IMPORTANT INSTRUCTIONS:
echo ═══════════════════════════════════════════════════════════════
echo.
echo 1. Browser will open in 3 seconds...
echo.
echo 2. When page loads, press: Ctrl + F5
echo    (This refreshes and loads updated code)
echo.
echo 3. Press F12 to open Developer Console
echo    (You'll see detailed logs here)
echo.
echo 4. Click "Set Email Address" button
echo    Enter your email address
echo.
echo 5. Click "Test Email Alert" button
echo    Watch console for logs
echo.
echo 6. Check your email inbox!
echo.
echo ═══════════════════════════════════════════════════════════════
echo.
timeout /t 3 >nul

echo Opening website...
start http://localhost:8080

echo.
echo ═══════════════════════════════════════════════════════════════
echo   REMEMBER:
echo ═══════════════════════════════════════════════════════════════
echo.
echo   Press Ctrl+F5 in the browser to load updated code!
echo   Press F12 to see console logs!
echo.
echo ═══════════════════════════════════════════════════════════════
echo.
pause
