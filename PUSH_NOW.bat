@echo off
color 0A
title Push to GitHub - Final Step
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║         🚀 PUSH TO GITHUB - FINAL STEP 🚀                      ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo Repository ready to push!
echo Commit created with 131 files.
echo.
echo ════════════════════════════════════════════════════════════════
echo  BEFORE PUSHING - CREATE REPOSITORY ON GITHUB
echo ════════════════════════════════════════════════════════════════
echo.
echo If you haven't created the repository yet:
echo.
echo 1. Go to: https://github.com/ShivamSingh0005
echo 2. Click "+" → "New repository"
echo 3. Repository name: anti-drone-detection
echo 4. Description: AI-powered anti-drone detection system
echo 5. Make it Public
echo 6. ❌ DON'T check: README, .gitignore, or license
echo 7. Click "Create repository"
echo.
echo ════════════════════════════════════════════════════════════════
echo  READY TO PUSH?
echo ════════════════════════════════════════════════════════════════
echo.
echo This will push to:
echo https://github.com/ShivamSingh0005/anti-drone-detection
echo.
pause

cd /d "%~dp0"

echo.
echo Adding remote repository...
git remote remove origin 2>nul
git remote add origin https://github.com/ShivamSingh0005/anti-drone-detection.git

echo.
echo ════════════════════════════════════════════════════════════════
echo  PUSHING TO GITHUB...
echo ════════════════════════════════════════════════════════════════
echo.
echo You'll need to authenticate with GitHub:
echo.
echo Username: ShivamSingh0005
echo Password: [Your Personal Access Token]
echo.
echo Get token at: https://github.com/settings/tokens
echo.

git push -u origin main

if %ERRORLEVEL% == 0 (
    echo.
    echo ════════════════════════════════════════════════════════════════
    echo  🎉 SUCCESS! Repository pushed to GitHub! 🎉
    echo ════════════════════════════════════════════════════════════════
    echo.
    echo Your repository is now live at:
    echo https://github.com/ShivamSingh0005/anti-drone-detection
    echo.
    echo Opening repository in browser...
    start https://github.com/ShivamSingh0005/anti-drone-detection
    echo.
) else (
    echo.
    echo ════════════════════════════════════════════════════════════════
    echo  ⚠️ PUSH FAILED
    echo ════════════════════════════════════════════════════════════════
    echo.
    echo Common issues:
    echo.
    echo 1. Repository doesn't exist on GitHub
    echo    → Create it at: https://github.com/new
    echo.
    echo 2. Wrong credentials
    echo    → Use Personal Access Token, not password
    echo    → Get token: https://github.com/settings/tokens
    echo.
    echo 3. Remote URL wrong
    echo    → Check: git remote -v
    echo.
)

echo.
pause
