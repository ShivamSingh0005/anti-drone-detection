@echo off
color 0B
title Push to GitHub - Anti-Drone Detection System
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║         🚀 PUSH TO GITHUB - ANTI-DRONE SYSTEM 🚀               ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo This will push your anti-drone detection system to GitHub.
echo.
echo Repository: https://github.com/ShivamSingh0005/anti-drone-detection
echo.
echo ════════════════════════════════════════════════════════════════
echo  IMPORTANT NOTES:
echo ════════════════════════════════════════════════════════════════
echo.
echo • Large model files (.pt) are excluded via .gitignore
echo • You can upload models separately via GitHub Releases
echo • You'll need GitHub authentication (token or credentials)
echo.
pause

cd /d "%~dp0"

echo.
echo ════════════════════════════════════════════════════════════════
echo  Step 1: Initializing Git Repository
echo ════════════════════════════════════════════════════════════════
echo.

REM Check if already initialized
if exist ".git" (
    echo ✓ Git repository already initialized
) else (
    echo Initializing new git repository...
    git init
    git branch -M main
    echo ✓ Repository initialized
)

echo.
echo ════════════════════════════════════════════════════════════════
echo  Step 2: Configuring Git User
echo ════════════════════════════════════════════════════════════════
echo.

git config --global user.name "ShivamSingh0005"
git config --global user.email "shivamjsingh2112@gmail.com"
echo ✓ Git user configured

echo.
echo ════════════════════════════════════════════════════════════════
echo  Step 3: Adding Files to Git
echo ════════════════════════════════════════════════════════════════
echo.

echo Adding all files (excluding .gitignore items)...
git add .
echo ✓ Files staged for commit

echo.
echo ════════════════════════════════════════════════════════════════
echo  Step 4: Creating Commit
echo ════════════════════════════════════════════════════════════════
echo.

git commit -m "Initial commit: Anti-drone detection system with YOLOv8n/YOLOv11n models, RTL-SDR integration, web dashboard, and backend API"
echo ✓ Commit created

echo.
echo ════════════════════════════════════════════════════════════════
echo  Step 5: Adding Remote Repository
echo ════════════════════════════════════════════════════════════════
echo.

REM Check if remote already exists
git remote get-url origin >nul 2>&1
if %ERRORLEVEL% == 0 (
    echo ✓ Remote 'origin' already exists
    git remote set-url origin https://github.com/ShivamSingh0005/anti-drone-detection.git
    echo ✓ Remote URL updated
) else (
    git remote add origin https://github.com/ShivamSingh0005/anti-drone-detection.git
    echo ✓ Remote 'origin' added
)

echo.
echo ════════════════════════════════════════════════════════════════
echo  Step 6: Pushing to GitHub
echo ════════════════════════════════════════════════════════════════
echo.
echo You may be prompted for GitHub credentials...
echo.

git push -u origin main

if %ERRORLEVEL% == 0 (
    echo.
    echo ════════════════════════════════════════════════════════════════
    echo  ✅ SUCCESS! Repository pushed to GitHub
    echo ════════════════════════════════════════════════════════════════
    echo.
    echo Your repository is now live at:
    echo https://github.com/ShivamSingh0005/anti-drone-detection
    echo.
    echo Next steps:
    echo 1. Visit repository and verify files
    echo 2. Add topics/tags for discoverability
    echo 3. Upload model files via GitHub Releases
    echo 4. Add screenshots to README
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
    echo    → Create it first at: https://github.com/new
    echo    → Name: anti-drone-detection
    echo    → Do NOT initialize with README/license
    echo.
    echo 2. Authentication failed
    echo    → Use Personal Access Token instead of password
    echo    → Create token at: https://github.com/settings/tokens
    echo    → Select 'repo' scope
    echo.
    echo 3. Remote already exists with different URL
    echo    → Check: git remote -v
    echo    → Update: git remote set-url origin [correct-url]
    echo.
)

echo.
echo Opening GitHub in browser...
start https://github.com/ShivamSingh0005/anti-drone-detection
echo.
pause
