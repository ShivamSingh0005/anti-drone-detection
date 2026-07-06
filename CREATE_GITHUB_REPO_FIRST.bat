@echo off
color 0E
title Create GitHub Repository First
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║         📝 CREATE GITHUB REPOSITORY - INSTRUCTIONS 📝          ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo Before pushing code, you need to create the repository on GitHub.
echo.
echo This will open GitHub in your browser to create the repository.
echo.
echo ════════════════════════════════════════════════════════════════
echo  FOLLOW THESE STEPS:
echo ════════════════════════════════════════════════════════════════
echo.
echo 1. Click "New" or the "+" button in top-right
echo 2. Fill in repository details:
echo.
echo    Repository name: anti-drone-detection
echo.
echo    Description: AI-powered anti-drone detection system using 
echo                 YOLOv8/YOLOv11 with RTL-SDR integration
echo.
echo    Visibility: Public (or Private if you prefer)
echo.
echo    ❌ DO NOT check any of these:
echo       □ Add a README file
echo       □ Add .gitignore
echo       □ Choose a license
echo.
echo    (We already have these files!)
echo.
echo 3. Click "Create repository"
echo.
echo 4. After creation, come back and run: PUSH_TO_GITHUB.bat
echo.
pause

echo.
echo Opening GitHub new repository page...
start https://github.com/new
echo.
echo ════════════════════════════════════════════════════════════════
echo  ✓ Browser opened
echo ════════════════════════════════════════════════════════════════
echo.
echo After creating the repository on GitHub:
echo 1. Close this window
echo 2. Run: PUSH_TO_GITHUB.bat
echo.
pause
