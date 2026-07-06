@echo off
color 0A
title Copy Trained Model Files to Dataset Folder
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║         📁 COPY TRAINED FILES TO DATASET FOLDER 📁             ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo This will copy all trained model files to your dataset folder.
echo.
echo Source: runs\detect\train10\
echo Destination: C:\Users\LENOVO\OneDrive\Desktop\anti-drone detection\
echo.
pause

cd /d "%~dp0"

echo.
echo ════════════════════════════════════════════════════════════════
echo  Copying files...
echo ════════════════════════════════════════════════════════════════
echo.

REM Create trained_model folder in dataset directory
set "DEST=C:\Users\LENOVO\OneDrive\Desktop\anti-drone detection\trained_model"
if not exist "%DEST%" mkdir "%DEST%"

REM Copy weights folder
echo [1/4] Copying weights folder (best.pt, last.pt)...
xcopy /E /I /Y "runs\detect\train10\weights" "%DEST%\weights"

REM Copy result files
echo [2/4] Copying result files...
copy /Y "runs\detect\train10\results.csv" "%DEST%\" 2>nul
copy /Y "runs\detect\train10\results.png" "%DEST%\" 2>nul
copy /Y "runs\detect\train10\confusion_matrix.png" "%DEST%\" 2>nul
copy /Y "runs\detect\train10\confusion_matrix_normalized.png" "%DEST%\" 2>nul

REM Copy curves
echo [3/4] Copying performance curves...
copy /Y "runs\detect\train10\F1_curve.png" "%DEST%\" 2>nul
copy /Y "runs\detect\train10\P_curve.png" "%DEST%\" 2>nul
copy /Y "runs\detect\train10\R_curve.png" "%DEST%\" 2>nul
copy /Y "runs\detect\train10\PR_curve.png" "%DEST%\" 2>nul

REM Copy config
echo [4/4] Copying training configuration...
copy /Y "runs\detect\train10\args.yaml" "%DEST%\" 2>nul

echo.
echo ════════════════════════════════════════════════════════════════
echo  ✅ FILES COPIED SUCCESSFULLY!
echo ════════════════════════════════════════════════════════════════
echo.
echo Your trained model files are now in:
echo %DEST%
echo.
echo Main files:
echo   - weights\best.pt       (Best model - use this!)
echo   - weights\last.pt       (Latest checkpoint)
echo   - results.csv           (Training metrics)
echo   - results.png           (Training curves)
echo   - confusion_matrix.png  (Model accuracy visualization)
echo.
echo Opening destination folder...
explorer "%DEST%"
echo.
pause
