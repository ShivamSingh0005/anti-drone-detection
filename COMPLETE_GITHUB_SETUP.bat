@echo off
color 0A
title Complete GitHub Setup - Anti-Drone Detection
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║      🚀 COMPLETE GITHUB SETUP - ANTI-DRONE SYSTEM 🚀           ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo This will set up EVERYTHING and push to GitHub automatically!
echo.
echo ════════════════════════════════════════════════════════════════
echo  WHAT WILL HAPPEN:
echo ════════════════════════════════════════════════════════════════
echo.
echo 1. Initialize Git repository
echo 2. Add all project files
echo 3. Create initial commit
echo 4. Connect to GitHub
echo 5. Push everything to: 
echo    https://github.com/ShivamSingh0005/anti-drone-detection
echo.
echo ════════════════════════════════════════════════════════════════
echo  BEFORE CONTINUING:
echo ════════════════════════════════════════════════════════════════
echo.
echo ⚠️ IMPORTANT: You need to create the GitHub repository first!
echo.
echo If you haven't created it yet:
echo 1. Press Ctrl+C to cancel
echo 2. Go to: https://github.com/new
echo 3. Repository name: anti-drone-detection
echo 4. Description: AI-powered anti-drone detection system
echo 5. Visibility: Public
echo 6. ❌ DO NOT check: README, .gitignore, or license
echo 7. Click "Create repository"
echo 8. Then come back and run this script again
echo.
echo If you've already created the repository, press any key to continue...
pause >nul

cd /d "%~dp0"

echo.
echo ════════════════════════════════════════════════════════════════
echo  [1/5] Initializing Git Repository...
echo ════════════════════════════════════════════════════════════════
echo.

if exist ".git" (
    echo ✓ Git already initialized, cleaning up...
    rd /s /q .git 2>nul
)

git init
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Git initialization failed!
    echo Please make sure Git is installed: https://git-scm.com/download/win
    pause
    exit /b 1
)
git branch -M main
echo ✓ Git repository initialized on 'main' branch

echo.
echo ════════════════════════════════════════════════════════════════
echo  [2/5] Configuring Git User...
echo ════════════════════════════════════════════════════════════════
echo.

git config user.name "ShivamSingh0005"
git config user.email "shivamjsingh2112@gmail.com"
echo ✓ User: ShivamSingh0005
echo ✓ Email: shivamjsingh2112@gmail.com

echo.
echo ════════════════════════════════════════════════════════════════
echo  [3/5] Adding Files to Repository...
echo ════════════════════════════════════════════════════════════════
echo.

echo Scanning project files...
git add .
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Failed to add files!
    pause
    exit /b 1
)

echo.
echo Files added (large files excluded by .gitignore):
echo   ✓ Source code (.py, .js, .html)
echo   ✓ Configuration files
echo   ✓ Documentation
echo   ✓ Scripts (.bat)
echo.
echo Files excluded:
echo   ✗ Model files (.pt) - too large for GitHub
echo   ✗ node_modules/ - can be reinstalled
echo   ✗ runs/ - training outputs
echo   ✗ Logs and temporary files
echo.
echo ✓ Files staged for commit

echo.
echo ════════════════════════════════════════════════════════════════
echo  [4/5] Creating Initial Commit...
echo ════════════════════════════════════════════════════════════════
echo.

git commit -m "Initial commit: Complete anti-drone detection system

- YOLOv8n 4-class model (Animal, Forest, Militant, UAV-Drone)
- YOLOv11n custom trained drone detection model
- RTL-SDR radio frequency detection integration
- Web-based dashboard with live monitoring
- Node.js backend API with MongoDB
- Email alert system
- Training scripts and utilities
- Complete documentation

Features:
✓ Dual AI detection system
✓ Real-time RF signal monitoring
✓ Interactive web interface
✓ RESTful API
✓ Smart alert notifications
✓ GPU-accelerated inference
✓ Edge computing optimized"

if %ERRORLEVEL% NEQ 0 (
    echo ❌ Commit failed!
    pause
    exit /b 1
)
echo ✓ Initial commit created

echo.
echo ════════════════════════════════════════════════════════════════
echo  [5/5] Pushing to GitHub...
echo ════════════════════════════════════════════════════════════════
echo.

git remote add origin https://github.com/ShivamSingh0005/anti-drone-detection.git 2>nul

echo Pushing to GitHub (you may need to authenticate)...
echo.
echo ⚠️ AUTHENTICATION REQUIRED:
echo.
echo Option 1: Personal Access Token (Recommended)
echo   - Username: ShivamSingh0005
echo   - Password: [Your GitHub Personal Access Token]
echo   - Get token at: https://github.com/settings/tokens
echo.
echo Option 2: GitHub Credentials
echo   - Username: ShivamSingh0005
echo   - Password: [Your GitHub password]
echo.

git push -u origin main

if %ERRORLEVEL% == 0 (
    echo.
    echo ════════════════════════════════════════════════════════════════
    echo  🎉 SUCCESS! Repository Created on GitHub! 🎉
    echo ════════════════════════════════════════════════════════════════
    echo.
    echo Your anti-drone detection system is now live at:
    echo https://github.com/ShivamSingh0005/anti-drone-detection
    echo.
    echo ════════════════════════════════════════════════════════════════
    echo  📋 NEXT STEPS:
    echo ════════════════════════════════════════════════════════════════
    echo.
    echo 1. ✓ Verify repository contents
    echo    https://github.com/ShivamSingh0005/anti-drone-detection
    echo.
    echo 2. Add repository topics/tags:
    echo    - machine-learning
    echo    - yolo
    echo    - computer-vision
    echo    - drone-detection
    echo    - anti-drone
    echo    - surveillance
    echo    - rtl-sdr
    echo    - object-detection
    echo.
    echo 3. Upload model files via GitHub Releases:
    echo    - Go to repository → Releases → Create release
    echo    - Tag: v1.0.0
    echo    - Attach: yolov8n_4class_best.pt
    echo    - Attach: best.pt (from training)
    echo.
    echo 4. Add screenshots:
    echo    - Take screenshots of dashboard
    echo    - Add to repository in /screenshots folder
    echo    - Update README.md with images
    echo.
    echo 5. Make repository discoverable:
    echo    - Add detailed description
    echo    - Enable GitHub Pages (optional)
    echo    - Share on social media
    echo.
    echo Opening repository in browser...
    timeout /t 3 >nul
    start https://github.com/ShivamSingh0005/anti-drone-detection
    echo.
) else (
    echo.
    echo ════════════════════════════════════════════════════════════════
    echo  ⚠️ PUSH FAILED - TROUBLESHOOTING
    echo ════════════════════════════════════════════════════════════════
    echo.
    echo Common issues and solutions:
    echo.
    echo 1. Repository doesn't exist
    echo    → Create at: https://github.com/new
    echo    → Name: anti-drone-detection
    echo    → Don't initialize with README
    echo    → Click "Create repository"
    echo    → Run this script again
    echo.
    echo 2. Authentication failed
    echo    → Use Personal Access Token (not password)
    echo    → Create token: https://github.com/settings/tokens
    echo    → Click "Generate new token (classic)"
    echo    → Select scope: repo
    echo    → Copy token and use as password
    echo.
    echo 3. Remote already exists
    echo    → Check: git remote -v
    echo    → Remove: git remote remove origin
    echo    → Run this script again
    echo.
    echo 4. Permission denied
    echo    → Verify repository ownership
    echo    → Check username: ShivamSingh0005
    echo    → Ensure you're logged into correct GitHub account
    echo.
    echo Opening GitHub for manual setup...
    start https://github.com/ShivamSingh0005?tab=repositories
    echo.
)

echo.
echo ════════════════════════════════════════════════════════════════
echo  📊 REPOSITORY STATISTICS:
echo ════════════════════════════════════════════════════════════════
echo.

echo Commit count:
git rev-list --count HEAD 2>nul

echo.
echo Files tracked:
git ls-files | find /c /v "" 2>nul

echo.
echo Repository size:
git count-objects -vH 2>nul | findstr "size-pack"

echo.
echo ════════════════════════════════════════════════════════════════
pause
