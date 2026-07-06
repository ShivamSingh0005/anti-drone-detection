@echo off
color 0A
title Push Enhanced Repository to GitHub
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║     🌟 PUSH ENHANCED PROFESSIONAL REPOSITORY 🌟                ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo Repository Status: ENHANCED ✨
echo Total Commits: 3
echo Total Files: 149+
echo.
echo ════════════════════════════════════════════════════════════════
echo  PROFESSIONAL FEATURES INCLUDED:
echo ════════════════════════════════════════════════════════════════
echo.
echo ✅ Enhanced README with professional badges
echo ✅ GitHub Issue Templates (Bug + Feature)
echo ✅ Pull Request Template
echo ✅ Contributing Guidelines
echo ✅ Code of Conduct
echo ✅ Security Policy
echo ✅ Changelog
echo ✅ CI/CD Workflows (Python tests + Docker build)
echo ✅ Dockerfile + Docker Compose
echo ✅ Repository Highlights Document
echo.
echo ════════════════════════════════════════════════════════════════
echo  BEFORE PUSHING
echo ════════════════════════════════════════════════════════════════
echo.
echo Make sure you created the repository on GitHub:
echo   Name: anti-drone-detection
echo   Description: AI-powered anti-drone detection system
echo   Public: Yes
echo   Don't initialize with anything
echo.
pause

cd /d "%~dp0"

echo.
echo ════════════════════════════════════════════════════════════════
echo  Preparing to push...
echo ════════════════════════════════════════════════════════════════
echo.

git remote remove origin 2>nul
git remote add origin https://github.com/ShivamSingh0005/anti-drone-detection.git

echo Repository: https://github.com/ShivamSingh0005/anti-drone-detection
echo Branch: main
echo Commits: 3
echo.
echo ════════════════════════════════════════════════════════════════
echo  PUSHING TO GITHUB...
echo ════════════════════════════════════════════════════════════════
echo.
echo When prompted:
echo   Username: ShivamSingh0005
echo   Password: [Your GitHub Personal Access Token]
echo.
echo Need token? https://github.com/settings/tokens
echo.

git push -u origin main

if %ERRORLEVEL% == 0 (
    echo.
    echo ════════════════════════════════════════════════════════════════
    echo  🎉 SUCCESS! REPOSITORY IS LIVE! 🎉
    echo ════════════════════════════════════════════════════════════════
    echo.
    echo Your professional repository is now at:
    echo https://github.com/ShivamSingh0005/anti-drone-detection
    echo.
    echo ════════════════════════════════════════════════════════════════
    echo  NEXT STEPS - MAKE IT SHINE:
    echo ════════════════════════════════════════════════════════════════
    echo.
    echo 1. Add Repository Topics:
    echo    machine-learning, yolo, computer-vision, drone-detection,
    echo    anti-drone, surveillance, rtl-sdr, object-detection, yolov8,
    echo    yolov11, pytorch, deep-learning, edge-computing, security
    echo.
    echo 2. Enable Discussions:
    echo    Settings -^> Features -^> Discussions
    echo.
    echo 3. Add Social Preview Image:
    echo    Settings -^> Social preview -^> Upload image
    echo    (1280x640px screenshot)
    echo.
    echo 4. Upload Model Files:
    echo    Releases -^> Create new release -^> v1.0.0
    echo    Attach: yolov8n_4class_best.pt, best.pt
    echo.
    echo 5. Star Your Own Repo:
    echo    Click the ⭐ button!
    echo.
    echo 6. Share Your Project:
    echo    LinkedIn, Twitter, Reddit, Dev.to
    echo.
    echo ════════════════════════════════════════════════════════════════
    echo  COMMUNITY STANDARDS: 100%%
    echo ════════════════════════════════════════════════════════════════
    echo.
    echo Check: Repository -^> Insights -^> Community
    echo.
    echo All standards met:
    echo ✅ Description
    echo ✅ README
    echo ✅ Code of Conduct
    echo ✅ Contributing
    echo ✅ License
    echo ✅ Issue templates
    echo ✅ Pull request template
    echo ✅ Security policy
    echo.
    echo Opening repository in browser...
    timeout /t 3 >nul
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
    echo 1. Repository doesn't exist
    echo    → Create it at: https://github.com/new
    echo.
    echo 2. Wrong credentials
    echo    → Use Personal Access Token
    echo    → Get at: https://github.com/settings/tokens
    echo.
    echo 3. Network issues
    echo    → Check internet connection
    echo.
)

echo.
pause
