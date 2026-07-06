@echo off
title Push to GitHub - Anti-Drone Detection
color 0A
cls
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║           🚀 PUSHING TO GITHUB NOW! 🚀                         ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo Repository: https://github.com/ShivamSingh0005/anti-drone-detection
echo Branch: main
echo Commits: 4 commits ready
echo Files: 150+ files
echo.
echo ════════════════════════════════════════════════════════════════
echo  AUTHENTICATION REQUIRED
echo ════════════════════════════════════════════════════════════════
echo.
echo You will be prompted for:
echo   Username: ShivamSingh0005
echo   Password: [Your GitHub Personal Access Token]
echo.
echo ⚠️  Use TOKEN, not password!
echo Get token at: https://github.com/settings/tokens
echo.
pause

cd /d "%~dp0"

echo.
echo Pushing to GitHub...
echo.

git push -u origin main

if %ERRORLEVEL% == 0 (
    echo.
    echo ════════════════════════════════════════════════════════════════
    echo  ✅ SUCCESS! REPOSITORY IS LIVE! ✅
    echo ════════════════════════════════════════════════════════════════
    echo.
    echo Your repository: https://github.com/ShivamSingh0005/anti-drone-detection
    echo.
    echo Opening in browser...
    start https://github.com/ShivamSingh0005/anti-drone-detection
    echo.
    echo ════════════════════════════════════════════════════════════════
    echo  NEXT STEPS:
    echo ════════════════════════════════════════════════════════════════
    echo.
    echo 1. Add repository topics/tags
    echo 2. Enable Discussions in Settings
    echo 3. Upload models via Releases
    echo 4. Add screenshots
    echo 5. Star your repo ⭐
    echo 6. Share on social media
    echo.
) else (
    echo.
    echo ════════════════════════════════════════════════════════════════
    echo  ❌ PUSH FAILED
    echo ════════════════════════════════════════════════════════════════
    echo.
    echo Common issues:
    echo 1. Wrong credentials - Use Personal Access Token
    echo 2. Network issue - Check internet connection
    echo 3. Repository access - Verify you own the repo
    echo.
    echo Get help: https://docs.github.com/en/authentication
    echo.
)

pause
