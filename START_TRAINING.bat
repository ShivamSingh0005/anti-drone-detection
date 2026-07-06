@echo off
echo ============================================
echo  STARTING DRONE DETECTION TRAINING
echo ============================================
echo.
echo Dataset: C:\Users\LENOVO\OneDrive\Desktop\anti-drone detection
echo Model: YOLOv11n
echo Epochs: 50
echo.
echo This will take 1-2 hours...
echo.
pause

cd /d "%~dp0"
python train_simple.py

pause
