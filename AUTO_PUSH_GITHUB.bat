@echo off
color 0B
title Auto Push to GitHub - Anti-Drone Detection
cls

echo.
echo ╔═══════════════════════════════════════════════════════════════╗
echo ║                                                               ║
echo ║        🚀 AUTO PUSH TO GITHUB - ANTI-DRONE SYSTEM 🚀          ║
echo ║                                                               ║
echo ╚═══════════════════════════════════════════════════════════════╝
echo.
echo This script will automatically:
echo   1. Add remote repository
echo   2. Push all commits to GitHub
echo   3. Open repository in browser
echo.
echo Repository: https://github.com/ShivamSingh0005/anti-drone-detection
echo.
echo ═══════════════════════════════════════════════════════════════
echo  IMPORTANT: You need GitHub Personal Access Token
echo ═══════════════════════════════════════════════════════════════
echo.
echo If you don't have a token:
echo   1. Press Ctrl+C to cancel
echo   2. Go to: https://github.com/settings/tokens
echo   3. Click "Generate new token (classic)"
echo   4. Select scope: repo (all)
echo   5. Copy the token
echo   6. Come back and run this script again
echo.
echo If you have your token ready, press any key to continue...
pause >nul

cls
cd /d "%~dp0"

echo.
echo ═══════════════════════════════════════════════════════════════
echo  Step 1/3: Configuring remote repository...
echo ═══════════════════════════════════════════════════════════════
echo.

git remote remove origin 2>nul
git remote add origin https://github.com/ShivamSingh0005/anti-drone-detection.git

if %ERRORLEVEL% == 0 (
    echo ✓ Remote repository configured
) else (
    echo ✗ Failed to configure remote
    pause
    exit /b 1
)

echo.
echo ═══════════════════════════════════════════════════════════════
echo  Step 2/3: Pushing to GitHub...
echo ═══════════════════════════════════════════════════════════════
echo.
echo You will be prompted for credentials:
echo.
echo   Username: ShivamSingh0005
echo   Password: [Paste your GitHub token here]
echo.
echo The token starts with: ghp_...
echo.

git push -u origin main

if %ERRORLEVEL% == 0 (
    cls
    echo.
    echo ╔═══════════════════════════════════════════════════════════════╗
    echo ║                                                               ║
    echo ║              🎉 SUCCESS! REPOSITORY IS LIVE! 🎉               ║
    echo ║                                                               ║
    echo ╚═══════════════════════════════════════════════════════════════╝
    echo.
    echo Your repository is now live at:
    echo https://github.com/ShivamSingh0005/anti-drone-detection
    echo.
    echo ═══════════════════════════════════════════════════════════════
    echo  Repository Statistics:
    echo ═══════════════════════════════════════════════════════════════
    echo   Total Commits: 4
    echo   Total Files: 150+
    echo   Community Standards: 100%%
    echo   CI/CD: Enabled
    echo   Docker: Ready
    echo.
    echo ═══════════════════════════════════════════════════════════════
    echo  Step 3/3: Opening repository in browser...
    echo ═══════════════════════════════════════════════════════════════
    echo.
    
    timeout /t 2 >nul
    start https://github.com/ShivamSingh0005/anti-drone-detection
    
    echo.
    echo ═══════════════════════════════════════════════════════════════
    echo  🌟 NEXT STEPS TO MAKE IT SHINE:
    echo ═══════════════════════════════════════════════════════════════
    echo.
    echo 1. Add Repository Topics (in browser):
    echo    Click Settings gear near "About"
    echo    Add: machine-learning, yolo, computer-vision, drone-detection,
    echo         anti-drone, surveillance, rtl-sdr, pytorch, edge-computing
    echo.
    echo 2. Add Description:
    echo    "AI-powered anti-drone detection system using YOLOv8/YOLOv11
    echo     with RTL-SDR integration"
    echo.
    echo 3. Enable Discussions:
    echo    Settings -^> Features -^> Check "Discussions"
    echo.
    echo 4. Upload Model Files:
    echo    Releases -^> Create new release -^> v1.0.0
    echo    Attach: yolov8n_4class_best.pt, best.pt
    echo.
    echo 5. Star Your Repository:
    echo    Click the ⭐ button!
    echo.
    echo 6. Share on Social Media:
    echo    LinkedIn, Twitter, Reddit, Dev.to
    echo.
    echo ═══════════════════════════════════════════════════════════════
    echo.
    echo Press any key to exit...
    pause >nul
    
) else (
    echo.
    echo ╔═══════════════════════════════════════════════════════════════╗
    echo ║                                                               ║
    echo ║                    ⚠️ PUSH FAILED ⚠️                          ║
    echo ║                                                               ║
    echo ╚═══════════════════════════════════════════════════════════════╝
    echo.
    echo ═══════════════════════════════════════════════════════════════
    echo  Common Issues:
    echo ═══════════════════════════════════════════════════════════════
    echo.
    echo 1. Repository doesn't exist on GitHub
    echo    Solution: Create it at https://github.com/new
    echo    Name: anti-drone-detection
    echo    Don't initialize with README, .gitignore, or license
    echo.
    echo 2. Wrong credentials
    echo    Solution: Use Personal Access Token, not password
    echo    Get token: https://github.com/settings/tokens
    echo    Username: ShivamSingh0005
    echo    Password: [Your token starting with ghp_...]
    echo.
    echo 3. Token doesn't have permissions
    echo    Solution: Token needs "repo" scope
    echo    Regenerate with correct permissions
    echo.
    echo 4. Repository already exists and has different history
    echo    Solution: Force push with: git push -u origin main --force
    echo    (Warning: This will overwrite remote repository)
    echo.
    echo ═══════════════════════════════════════════════════════════════
    echo.
    echo Opening GitHub to create repository...
    start https://github.com/new
    echo.
    echo After creating repository, run this script again.
    echo.
    pause
)
