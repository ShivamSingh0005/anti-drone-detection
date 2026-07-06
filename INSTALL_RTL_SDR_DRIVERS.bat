@echo off
echo ═══════════════════════════════════════════════════════════════
echo   RTL-SDR DRIVER INSTALLATION
echo ═══════════════════════════════════════════════════════════════
echo.
echo This will help you install RTL-SDR drivers for Windows.
echo.
echo STEPS:
echo 1. Download RTL-SDR drivers
echo 2. Extract and copy DLL files
echo 3. Test RTL-SDR hardware
echo 4. Restart SDR service
echo.
pause

echo.
echo Opening RTL-SDR download page...
echo.
echo Please download: rtl-sdr-blog-release.zip
echo.
start https://github.com/rtlsdrblog/rtl-sdr-blog/releases

echo.
echo ═══════════════════════════════════════════════════════════════
echo   MANUAL STEPS REQUIRED
echo ═══════════════════════════════════════════════════════════════
echo.
echo 1. Download rtl-sdr-blog-release.zip from the opened page
echo 2. Extract the ZIP file
echo 3. Go to the x64 folder
echo 4. Copy these files:
echo    - rtlsdr.dll
echo    - libusb-1.0.dll
echo.
echo 5. Paste them to: C:\Windows\System32\
echo    (You may need Administrator rights)
echo.
echo 6. After copying, press any key to test...
echo.
pause

echo.
echo Testing RTL-SDR hardware...
python test_rtlsdr.py

echo.
echo ═══════════════════════════════════════════════════════════════
echo   NEXT STEPS
echo ═══════════════════════════════════════════════════════════════
echo.
echo If test passed:
echo   1. Close all terminal windows
echo   2. Run: START_WITH_SDR.bat
echo   3. System will use real RTL-SDR hardware!
echo.
echo If test failed:
echo   - Make sure DLL files are in System32
echo   - Try restarting computer
echo   - Check RTL-SDR is plugged in
echo   - See: FIX_RTL_SDR_WINDOWS.txt
echo.
pause
