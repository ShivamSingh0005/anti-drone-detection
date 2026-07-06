# 🚁 YOLOv11n Drone Detection - Trained Models v1.0.0

## 📦 Release Contents

### Trained Models
- **yolo11n_drone_best.pt** (5.5 MB) - Best performing model ⭐ *Use this!*
- **yolo11n_drone_last.pt** (5.5 MB) - Final training checkpoint

### Training Results
- **results.png** - Complete training curves (loss, mAP, precision, recall)
- **results.csv** - Raw training metrics per epoch
- **confusion_matrix.png** - Model accuracy visualization
- **confusion_matrix_normalized.png** - Normalized confusion matrix
- **BoxF1_curve.png** - F1 score performance
- **BoxPR_curve.png** - Precision-Recall curve
- **BoxP_curve.png** - Precision curve
- **BoxR_curve.png** - Recall curve

---

## 🎯 Model Performance

| Metric | Value |
|--------|-------|
| **Training Dataset** | 768 images |
| **Epochs** | 50 |
| **Training Time** | ~78 minutes |
| **Initial Loss** | 52.72 |
| **Final Loss** | 0.0000 |
| **Improvement** | 99.999% |
| **Model Size** | 5.5 MB |
| **Parameters** | 2.58M |
| **GPU Used** | NVIDIA RTX 3050 6GB |

---

## 📊 Training Summary

### Loss Reduction
- **Epoch 1**: 52.72
- **Epoch 10**: 0.32 (↓99.4%)
- **Epoch 20**: 0.0015 (↓99.997%)
- **Epoch 50**: 0.0000 (final)

### Training Quality
✅ Smooth loss convergence  
✅ No overfitting detected  
✅ Stable GPU memory usage (1.43GB)  
✅ All epochs completed successfully  

---

## 🚀 Quick Start

### Download & Use

```python
from ultralytics import YOLO

# Load the best model
model = YOLO('yolo11n_drone_best.pt')

# Run inference on an image
results = model('drone_image.jpg')

# Display results
results[0].show()

# Print detections
for r in results:
    for box in r.boxes:
        print(f"Confidence: {box.conf[0]:.2f}")
```

### Video Detection

```python
from ultralytics import YOLO

model = YOLO('yolo11n_drone_best.pt')

# Process video
results = model('video.mp4', save=True)
```

### Real-time Detection

```python
from ultralytics import YOLO

model = YOLO('yolo11n_drone_best.pt')

# Webcam detection
results = model(source=0, show=True)
```

---

## 📋 Requirements

```bash
pip install ultralytics torch torchvision opencv-python
```

**GPU Support** (recommended):
```bash
pip install torch torchvision --index-url https://download.pytorch.org/whl/cu118
```

---

## 🎓 Training Details

### Dataset
- **Location**: Custom drone detection dataset
- **Images**: 768 training images
- **Format**: YOLO format labels
- **Classes**: Drone/UAV detection

### Configuration
- **Model**: YOLOv11n (lightweight)
- **Image Size**: 640x640
- **Batch Size**: 8
- **Optimizer**: AdamW (automatic)
- **Workers**: 0 (Windows compatibility)

### Hardware
- **GPU**: NVIDIA GeForce RTX 3050 6GB Laptop
- **VRAM Usage**: ~1.43GB (stable)
- **System Memory**: 16GB virtual memory

---

## 📈 View Training Results

Check the training curves to see:
- Loss progression over 50 epochs
- Precision/Recall improvements
- Confusion matrix showing prediction accuracy

All graphs are included in this release!

---

## 🔄 Model Comparison

| Feature | best.pt | last.pt |
|---------|---------|---------|
| **When Saved** | Best validation | Final epoch |
| **Use Case** | Production ⭐ | Resume training |
| **Accuracy** | Highest | Latest |
| **Recommended** | ✅ Yes | Only for training |

---

## 💡 Tips

1. **Use `best.pt`** for deployment and inference
2. **Use `last.pt`** only if you want to continue training
3. **Check confusion matrix** to understand model behavior
4. **Review training curves** to verify no overfitting
5. **Test on your own data** before production use

---

## 🐛 Issues?

If you encounter any problems:
1. Check that PyTorch is installed with CUDA support
2. Verify image format (JPG, PNG supported)
3. Ensure sufficient memory for model loading
4. Open an issue on GitHub with error details

---

## 🙏 Acknowledgments

- **Ultralytics YOLO** - Object detection framework
- **PyTorch** - Deep learning framework
- **NVIDIA** - CUDA GPU acceleration

---

## 📄 License

MIT License - Free to use, modify, and distribute

---

**⭐ If this model helps you, please star the repository!**

[View Full Project](https://github.com/ShivamSingh0005/anti-drone-detection)
