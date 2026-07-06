@echo off
title Prepare Release Files
color 0B
cls
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║           📦 PREPARING RELEASE FILES 📦                        ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo This will copy your trained models and graphs to a release folder.
echo.
pause

cd /d "%~dp0"

echo.
echo Creating release folder...
mkdir release 2>nul
mkdir "release\models" 2>nul
mkdir "release\training_results" 2>nul

echo.
echo Copying model files...
copy "runs\detect\train10\weights\best.pt" "release\models\yolo11n_drone_best.pt"
copy "runs\detect\train10\weights\last.pt" "release\models\yolo11n_drone_last.pt"

echo.
echo Copying training results...
copy "runs\detect\train10\results.png" "release\training_results\"
copy "runs\detect\train10\results.csv" "release\training_results\"
copy "runs\detect\train10\confusion_matrix.png" "release\training_results\"
copy "runs\detect\train10\confusion_matrix_normalized.png" "release\training_results\"
copy "runs\detect\train10\BoxF1_curve.png" "release\training_results\"
copy "runs\detect\train10\BoxPR_curve.png" "release\training_results\"
copy "runs\detect\train10\BoxP_curve.png" "release\training_results\"
copy "runs\detect\train10\BoxR_curve.png" "release\training_results\"

echo.
echo ════════════════════════════════════════════════════════════════
echo  ✅ RELEASE FILES READY!
echo ════════════════════════════════════════════════════════════════
echo.
echo Files copied to: release\
echo.
echo Models:
echo   - yolo11n_drone_best.pt  (5.5 MB)
echo   - yolo11n_drone_last.pt  (5.5 MB)
echo.
echo Training Results:
echo   - results.png (training curves)
echo   - confusion_matrix.png
echo   - All performance curves
echo.
echo ════════════════════════════════════════════════════════════════
echo  NEXT: UPLOAD TO GITHUB RELEASE
echo ════════════════════════════════════════════════════════════════
echo.
echo 1. Go to: https://github.com/ShivamSingh0005/anti-drone-detection/releases
echo 2. Click "Create a new release"
echo 3. Tag: v1.0.0
echo 4. Title: "YOLOv11n Drone Detection - Trained Models"
echo 5. Attach all files from release\ folder
echo 6. Publish!
echo.
explorer release
pause
