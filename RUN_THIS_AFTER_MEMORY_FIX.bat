@echo off
color 0A
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║         🚁 DRONE DETECTION TRAINING - 50 EPOCHS 🚁             ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo ✅ Dataset: C:\Users\LENOVO\OneDrive\Desktop\anti-drone detection
echo ✅ Model: YOLOv11n (Nano - Edge Optimized)
echo ✅ Epochs: 50
echo ✅ Image Size: 640x640
echo ✅ GPU: NVIDIA RTX 3050 6GB
echo ✅ Batch Size: 8
echo.
echo ⏱️  Estimated Time: 1-2 hours
echo.
echo ═══════════════════════════════════════════════════════════════
echo  IMPORTANT: Did you increase virtual memory and restart?
echo ═══════════════════════════════════════════════════════════════
echo.
echo If NO - Read FIX_MEMORY_FOR_TRAINING.txt first!
echo If YES - Press any key to start training...
echo.
pause

cd /d "%~dp0"

echo.
echo ════════════════════════════════════════════════════════════════
echo  STARTING TRAINING...
echo ════════════════════════════════════════════════════════════════
echo.

python train_simple.py

echo.
echo ════════════════════════════════════════════════════════════════
echo  TRAINING FINISHED!
echo ════════════════════════════════════════════════════════════════
echo.
echo ✅ Best model weights saved to:
echo    runs\detect\drone_training_v1\weights\best.pt
echo.
echo Next steps:
echo 1. Copy best.pt to your project
echo 2. Update ml_service.py to use new model
echo 3. Restart surveillance system
echo.
pause
