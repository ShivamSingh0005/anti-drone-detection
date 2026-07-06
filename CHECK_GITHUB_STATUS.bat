@echo off
color 0E
title Check GitHub Status
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║            📊 CHECK GITHUB REPOSITORY STATUS 📊                ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

cd /d "%~dp0"

echo Checking Git and GitHub status...
echo.

echo ════════════════════════════════════════════════════════════════
echo  Git Installation
echo ════════════════════════════════════════════════════════════════
git --version 2>nul
if %ERRORLEVEL% == 0 (
    echo ✓ Git is installed
) else (
    echo ❌ Git is NOT installed
    echo    Download from: https://git-scm.com/download/win
)

echo.
echo ════════════════════════════════════════════════════════════════
echo  Git Configuration
echo ════════════════════════════════════════════════════════════════
git config --global user.name 2>nul
if %ERRORLEVEL% == 0 (
    echo ✓ User Name: 
    git config --global user.name
) else (
    echo ⚠️ User name not configured
)

git config --global user.email 2>nul
if %ERRORLEVEL% == 0 (
    echo ✓ User Email: 
    git config --global user.email
) else (
    echo ⚠️ User email not configured
)

echo.
echo ════════════════════════════════════════════════════════════════
echo  Local Repository Status
echo ════════════════════════════════════════════════════════════════
if exist ".git" (
    echo ✓ Git repository initialized
    
    echo.
    echo Current branch:
    git branch --show-current 2>nul
    
    echo.
    echo Commit count:
    git rev-list --count HEAD 2>nul
    
    echo.
    echo Last commit:
    git log -1 --oneline 2>nul
    
    echo.
    echo Remote repositories:
    git remote -v 2>nul
    
    echo.
    echo Repository status:
    git status -s 2>nul | find /c /v ""
    echo file(s) with changes
    
) else (
    echo ❌ Git repository NOT initialized
    echo    Run: COMPLETE_GITHUB_SETUP.bat to initialize
)

echo.
echo ════════════════════════════════════════════════════════════════
echo  Files to be Uploaded
echo ════════════════════════════════════════════════════════════════
echo.
echo Source files:
dir /b *.py 2>nul | find /c /v ""
echo Python files

dir /b *.bat 2>nul | find /c /v ""
echo Batch scripts

dir /b *.txt 2>nul | find /c /v ""
echo Documentation files

dir /b *.md 2>nul | find /c /v ""
echo Markdown files

dir /b *.yaml 2>nul | find /c /v ""
echo Config files

echo.
echo Frontend:
if exist "frontend" (
    echo ✓ Frontend folder exists
    dir /b frontend\*.html 2>nul | find /c /v ""
    echo HTML files
) else (
    echo ⚠️ Frontend folder not found
)

echo.
echo Backend:
if exist "backend" (
    echo ✓ Backend folder exists
    dir /b backend\*.js 2>nul | find /c /v ""
    echo JavaScript files
) else (
    echo ⚠️ Backend folder not found
)

echo.
echo ════════════════════════════════════════════════════════════════
echo  Large Files (Excluded by .gitignore)
echo ════════════════════════════════════════════════════════════════
echo.
echo Model files (.pt):
dir /b *.pt 2>nul | find /c /v ""
echo files found (will NOT be uploaded)

echo.
echo Training outputs:
if exist "runs" (
    echo ✓ runs/ folder exists (excluded from git)
) else (
    echo ⚠️ runs/ folder not found
)

echo.
echo ════════════════════════════════════════════════════════════════
echo  GitHub Repository
echo ════════════════════════════════════════════════════════════════
echo.
echo Target repository:
echo https://github.com/ShivamSingh0005/anti-drone-detection
echo.
echo Checking if repository exists...
curl -s -o nul -w "%%{http_code}" https://github.com/ShivamSingh0005/anti-drone-detection 2>nul
if %ERRORLEVEL% == 0 (
    echo ✓ Repository is accessible
) else (
    echo ⚠️ Cannot verify repository (may not exist or network issue)
)

echo.
echo ════════════════════════════════════════════════════════════════
echo  Required Files Status
echo ════════════════════════════════════════════════════════════════
echo.

if exist "README.md" (echo ✓ README.md) else (echo ❌ README.md missing)
if exist ".gitignore" (echo ✓ .gitignore) else (echo ❌ .gitignore missing)
if exist "LICENSE" (echo ✓ LICENSE) else (echo ❌ LICENSE missing)
if exist "requirements.txt" (echo ✓ requirements.txt) else (echo ❌ requirements.txt missing)

echo.
echo ════════════════════════════════════════════════════════════════
echo  Next Steps
echo ════════════════════════════════════════════════════════════════
echo.

if not exist ".git" (
    echo 1. Initialize repository: COMPLETE_GITHUB_SETUP.bat
    echo 2. Create GitHub repository first: CREATE_GITHUB_REPO_FIRST.bat
) else (
    git remote get-url origin >nul 2>&1
    if %ERRORLEVEL% NEQ 0 (
        echo 1. Add remote: git remote add origin [url]
        echo 2. Or run: COMPLETE_GITHUB_SETUP.bat
    ) else (
        git diff --quiet HEAD 2>nul
        if %ERRORLEVEL% NEQ 0 (
            echo 1. You have uncommitted changes
            echo 2. Commit: git commit -am "Update"
            echo 3. Push: git push
        ) else (
            echo ✓ Everything looks ready!
            echo.
            echo If not pushed yet, run: COMPLETE_GITHUB_SETUP.bat
            echo.
            echo If already pushed, visit:
            echo https://github.com/ShivamSingh0005/anti-drone-detection
        )
    )
)

echo.
echo ════════════════════════════════════════════════════════════════
pause
