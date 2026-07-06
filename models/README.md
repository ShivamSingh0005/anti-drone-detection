# 📦 Trained Models

## Download Pre-trained Models

### YOLOv11n Custom Drone Detection Model

**Download from [Releases](https://github.com/ShivamSingh0005/anti-drone-detection/releases)**

- **best.pt** (5.5 MB) - Best performing model (recommended)
- **last.pt** (5.5 MB) - Final checkpoint
- Training graphs and metrics included

### Model Performance

- **Training Dataset**: 768 images
- **Epochs**: 50
- **Training Time**: ~78 minutes
- **Loss Reduction**: 52.72 → 0.0000 (99.999%)
- **GPU**: NVIDIA RTX 3050 6GB

### Training Results

See training curves and confusion matrix in the [Releases](https://github.com/ShivamSingh0005/anti-drone-detection/releases) section.

## Usage

```python
from ultralytics import YOLO

# Load the model
model = YOLO('best.pt')

# Run inference
results = model('image.jpg')
results[0].show()
```

## Model Files Location

Due to GitHub's file size limits, model files are hosted in **Releases**.

[📥 Download Models](https://github.com/ShivamSingh0005/anti-drone-detection/releases)
