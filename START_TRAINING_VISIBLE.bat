@echo off
color 0A
title Drone Detection Training - YOLOv11n - 50 Epochs
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║         🚁 DRONE DETECTION TRAINING - VISIBLE MODE 🚁          ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo Starting training in THIS window...
echo You will see live progress bars and metrics!
echo.
echo DO NOT CLOSE THIS WINDOW while training!
echo.
pause

cd /d "%~dp0"
python train_simple.py

echo.
echo ════════════════════════════════════════════════════════════════
echo  TRAINING COMPLETE!
echo ════════════════════════════════════════════════════════════════
echo.
pause
