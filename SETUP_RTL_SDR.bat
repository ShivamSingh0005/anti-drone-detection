@echo off
echo ═══════════════════════════════════════════════════════════════
echo   RTL-SDR HARDWARE SETUP
echo ═══════════════════════════════════════════════════════════════
echo.

echo This script will:
echo   1. Install Python dependencies for RTL-SDR
echo   2. Test RTL-SDR hardware connection
echo   3. Verify everything is working
echo.
pause

echo.
echo [1/3] Installing Python dependencies...
echo.
pip install pyrtlsdr numpy flask flask-cors

if %errorlevel% neq 0 (
    echo.
    echo ✗ Installation failed!
    echo.
    echo Please check:
    echo   - Python is installed
    echo   - pip is working
    echo   - Internet connection
    echo.
    pause
    exit /b 1
)

echo.
echo ✓ Dependencies installed successfully!
echo.

echo [2/3] Testing RTL-SDR hardware...
echo.
python test_rtlsdr.py

echo.
echo [3/3] Setup complete!
echo.
echo ═══════════════════════════════════════════════════════════════
echo   NEXT STEPS
echo ═══════════════════════════════════════════════════════════════
echo.
echo If the test passed:
echo   1. Run: START_WITH_SDR.bat
echo   2. System will use real RTL-SDR hardware
echo   3. You'll see real RF signals!
echo.
echo If the test failed:
echo   1. Check RTL-SDR is plugged in
echo   2. Install drivers with Zadig (Windows)
echo   3. Try different USB port
echo   4. See: SDR_INTEGRATION_GUIDE.txt
echo.
echo ═══════════════════════════════════════════════════════════════
pause
