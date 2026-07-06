# 🚁 Anti-Drone Detection & Surveillance System

<div align="center">

[![YOLOv11](https://img.shields.io/badge/YOLOv11-Ultralytics-blue?style=for-the-badge)](https://github.com/ultralytics/ultralytics)
[![Python](https://img.shields.io/badge/Python-3.8%2B-green?style=for-the-badge&logo=python)](https://www.python.org/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)
[![Node.js](https://img.shields.io/badge/Node.js-16%2B-339933?style=for-the-badge&logo=node.js)](https://nodejs.org/)

[![Status](https://img.shields.io/badge/Status-Production%20Ready-success?style=for-the-badge)](https://github.com/ShivamSingh0005/anti-drone-detection)
[![Architecture](https://img.shields.io/badge/Architecture-Edge%20Computing-orange?style=for-the-badge)](https://github.com/ShivamSingh0005/anti-drone-detection)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=for-the-badge)](http://makeapullrequest.com)

### 🎯 AI-Powered Drone Detection with Computer Vision + Radio Frequency Analysis

*A complete surveillance system combining YOLOv8n/YOLOv11n deep learning models with RTL-SDR hardware for comprehensive aerial threat monitoring*

[Features](#-features) • [Demo](#-demo) • [Installation](#-quick-start) • [Documentation](#-project-structure) • [Contributing](#-contributing)

---

</div>

## 📦 Download Trained Models

**All trained models and training results are available in [Releases](https://github.com/ShivamSingh0005/anti-drone-detection/releases)**

### YOLOv11n Custom Drone Detection Model
- **best.pt** (5.5 MB) - Best performing model ⭐
- **last.pt** (5.5 MB) - Final checkpoint
- Training curves, confusion matrix, and all performance graphs included

### Model Performance
- **Training**: 768 images, 50 epochs (~78 min)
- **Loss Reduction**: 52.72 → 0.0000 (99.999%)
- **GPU**: NVIDIA RTX 3050 6GB

[📥 Download Models from Releases](https://github.com/ShivamSingh0005/anti-drone-detection/releases)

---

## 📸 Training Results

<div align="center">

![Training Curves](https://via.placeholder.com/800x400/0066cc/ffffff?text=Training+Curves+-+See+Releases)
*Loss, mAP, Precision, Recall curves available in Releases*

![Confusion Matrix](https://via.placeholder.com/400x400/00cc66/ffffff?text=Confusion+Matrix+-+See+Releases)
*Model accuracy visualization in Releases*

</div>

---

## ⭐ Star History

[![Star History Chart](https://api.star-history.com/svg?repos=ShivamSingh0005/anti-drone-detection&type=Date)](https://star-history.com/#ShivamSingh0005/anti-drone-detection&Date)

---

A complete AI-powered anti-drone detection and surveillance system combining **YOLOv8n (4-class)** and **YOLOv11n (drone-specific)** models with RTL-SDR radio frequency detection for comprehensive threat monitoring

---

## 🎯 Features

### 🤖 Dual AI Detection System
- **YOLOv8n 4-Class Model** (92.96% mAP@0.5)
  - Animal Detection
  - Forest/Vegetation Detection
  - Militant/Person Detection
  - UAV/Drone Detection

- **YOLOv11n Custom Trained Drone Model**
  - Specialized drone detection
  - Trained on 768+ images
  - Optimized for edge deployment
  - Real-time inference capable

### 📡 RTL-SDR Radio Frequency Detection
- Real-time RF signal monitoring
- 2.4 GHz frequency detection (common drone bands)
- Rafael Micro R820T tuner support
- Combined visual + RF detection

### 🌐 Web-Based Dashboard
- Live camera feed monitoring
- Real-time threat detection
- Detection history and analytics
- Interactive alert system

### 📧 Smart Alert System
- Email notifications for threats
- Configurable alert thresholds
- Multi-recipient support
- Gmail SMTP integration

### 🔌 Backend API
- RESTful API (Node.js + Express)
- MongoDB database integration
- Authentication & authorization
- Device management
- Analytics endpoints

---

## 🏗️ System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    Frontend (Port 8080)                     │
│              React-based Web Dashboard                      │
└─────────────────┬───────────────────────────────────────────┘
                  │
         ┌────────┴────────┐
         │                 │
┌────────▼────────┐ ┌─────▼──────────┐
│  Backend API    │ │  ML Service    │
│  (Port 5000)    │ │  (Port 5001)   │
│  Node.js        │ │  Python/YOLO   │
└────────┬────────┘ └─────┬──────────┘
         │                │
    ┌────▼────┐      ┌────▼────┐
    │ MongoDB │      │ RTL-SDR │
    │Database │      │ Service │
    └─────────┘      └─────────┘
```

---

## 📋 Requirements

### Hardware
- **GPU**: NVIDIA GPU with CUDA support (recommended: RTX 3050 or better)
- **RAM**: 8GB minimum, 16GB recommended
- **Storage**: 10GB free space
- **Camera**: USB webcam or IP camera
- **RTL-SDR** (Optional): RTL-SDR dongle with Rafael Micro R820T tuner

### Software
- Python 3.8+
- Node.js 16+
- CUDA Toolkit 11.8+ (for GPU acceleration)
- MongoDB (for backend)
- Git

---

## 🚀 Quick Start

### 1. Clone Repository
```bash
git clone https://github.com/ShivamSingh0005/anti-drone-detection.git
cd anti-drone-detection
```

### 2. Install Python Dependencies
```bash
pip install -r requirements.txt
```

### 3. Install Backend Dependencies
```bash
cd backend
npm install
cd ..
```

### 4. Configure Environment
```bash
# Copy and edit environment file
copy backend\.env.example backend\.env

# Edit backend\.env with your settings:
# - MongoDB connection string
# - Gmail credentials for alerts
# - Port configurations
```

### 5. Start All Services

**Option A: Automated Start (Windows)**
```bash
START_SYSTEM.bat
```

**Option B: Manual Start**

Terminal 1 - ML Service:
```bash
python ml_service.py
```

Terminal 2 - Backend API:
```bash
cd backend
npm start
```

Terminal 3 - Frontend:
```bash
cd frontend
python -m http.server 8080
```

Terminal 4 - RTL-SDR (Optional):
```bash
python sdr_service.py
```

### 6. Access Dashboard
Open browser: `http://localhost:8080`

---

## 🎓 Training Your Own Model

### Prerequisites
1. Prepare dataset in YOLO format:
   ```
   dataset/
   ├── Images/
   │   ├── Train/
   │   ├── Valid/
   │   └── Test/
   └── Labels/ (corresponding .txt files)
   ```

### Training Steps

1. **Update Dataset Configuration**
   ```bash
   # Edit data_drone_training.yaml
   # Set paths to your dataset
   ```

2. **Run Training Script**
   ```bash
   python train_simple.py
   ```

3. **Monitor Training**
   - Training progress shown in terminal
   - Results saved to `runs/detect/trainX/`
   - GPU usage monitored automatically

4. **Copy Trained Model**
   ```bash
   COPY_TRAINED_FILES.bat
   ```

5. **Integrate Model**
   - Update `ml_service.py` with path to `best.pt`
   - Restart ML service

### Training Configuration
- **Model**: YOLOv11n (2.58M parameters)
- **Epochs**: 50 (configurable)
- **Batch Size**: 8 (adjust based on GPU memory)
- **Image Size**: 640x640
- **Optimizer**: AdamW (automatic)

### Training Results
After training, you'll get:
- `best.pt` - Best performing model
- `last.pt` - Final checkpoint
- `results.csv` - Training metrics
- `confusion_matrix.png` - Accuracy visualization
- Performance curves (F1, Precision, Recall)

---

## 📁 Project Structure

```
anti-drone-detection/
├── backend/                    # Node.js API server
│   ├── src/
│   │   ├── controllers/       # API controllers
│   │   ├── models/            # Database models
│   │   ├── routes/            # API routes
│   │   ├── middleware/        # Auth, validation
│   │   └── services/          # Business logic
│   ├── .env.example          # Environment template
│   └── package.json
│
├── frontend/                  # Web dashboard
│   ├── index.html            # Main UI
│   ├── js/
│   │   ├── combined-detection.js
│   │   ├── sdr-integration.js
│   │   └── trained-model-detection.js
│   └── css/
│
├── ml_service.py             # YOLO detection service
├── sdr_service.py            # RTL-SDR RF detection
├── train_simple.py           # Model training script
├── data_drone_training.yaml  # Training configuration
├── requirements.txt          # Python dependencies
│
├── models/                   # Trained models
│   ├── yolov8n_4class_best.pt
│   └── yolo11n.pt
│
├── runs/                     # Training outputs
│   └── detect/
│       └── trainX/
│           ├── weights/
│           │   ├── best.pt
│           │   └── last.pt
│           └── results/
│
└── docs/                     # Documentation
    ├── SETUP_GUIDE.txt
    ├── TRAINING_GUIDE.txt
    └── API_DOCUMENTATION.md
```

---

## 🔧 Configuration

### ML Service Configuration
Edit `ml_service.py`:
```python
# Model selection
MODEL_PATH = 'yolov8n_4class_best.pt'  # or your custom model

# Detection settings
CONFIDENCE_THRESHOLD = 0.5
IOU_THRESHOLD = 0.45

# Camera settings
CAMERA_INDEX = 0  # 0 for default webcam
FRAME_WIDTH = 640
FRAME_HEIGHT = 480
```

### Backend API Configuration
Edit `backend/.env`:
```env
# Server
PORT=5000

# Database
MONGODB_URI=mongodb://localhost:27017/surveillance

# Email Alerts
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASS=your-app-password
ALERT_EMAIL=recipient@example.com

# JWT
JWT_SECRET=your-secret-key
```

### RTL-SDR Configuration
Edit `sdr_service.py`:
```python
# Frequency settings
CENTER_FREQ = 2.4e9  # 2.4 GHz
SAMPLE_RATE = 2.4e6

# Detection threshold
SIGNAL_THRESHOLD = -50  # dBm
```

---

## 📊 Model Performance

### YOLOv8n 4-Class Model
- **mAP@0.5**: 92.96%
- **Classes**: Animal, Forest, Militant, UAV-Drone
- **Parameters**: 3.15M
- **Inference Speed**: ~25ms (RTX 3050)

### YOLOv11n Custom Drone Model
- **Training Time**: ~78 minutes (50 epochs)
- **Loss Reduction**: 52.72 → 0.0000 (99.99%)
- **Parameters**: 2.58M
- **Dataset**: 768 training images
- **Inference Speed**: ~20ms (RTX 3050)

---

## 🛠️ Troubleshooting

### Common Issues

**1. CUDA Out of Memory**
```python
# Reduce batch size in train_simple.py
batch=4  # instead of 8
```

**2. Windows Multiprocessing Error**
```python
# Already handled in train_simple.py
if __name__ == '__main__':
    # Training code here
```

**3. RTL-SDR Not Detected**
```bash
# Install Zadig drivers
INSTALL_RTL_SDR_DRIVERS.bat
```

**4. Email Alerts Not Working**
- Enable "Less secure app access" in Gmail
- Or use App Passwords (recommended)
- Check SMTP credentials in `.env`

**5. Virtual Memory Error (Windows)**
```
# Increase virtual memory:
# Control Panel → System → Advanced → Performance Settings
# Set: Initial: 16384 MB, Maximum: 32768 MB
# Restart computer
```

---

## 📚 API Documentation

### Detection Endpoints

**POST /api/detect**
```json
{
  "image": "base64_encoded_image"
}
```
Response:
```json
{
  "success": true,
  "detections": [
    {
      "class": "UAV-Drone",
      "confidence": 0.95,
      "bbox": [x1, y1, x2, y2]
    }
  ],
  "timestamp": "2024-01-01T00:00:00Z"
}
```

**GET /api/alerts**
- Get detection alert history

**GET /api/analytics**
- Get detection statistics

See full API documentation in `docs/API_DOCUMENTATION.md`

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Shivam Singh**
- GitHub: [@ShivamSingh0005](https://github.com/ShivamSingh0005)
- Email: shivamjsingh2112@gmail.com

---

## 🙏 Acknowledgments

- [Ultralytics YOLO](https://github.com/ultralytics/ultralytics) - Object detection framework
- [RTL-SDR](https://www.rtl-sdr.com/) - Software Defined Radio
- OpenCV - Computer vision library
- Node.js & Express - Backend framework

---

## 📸 Screenshots

### Detection Dashboard
*Real-time drone detection with confidence scores*

### Training Results
*Training curves showing model convergence*

### Alert System
*Email notifications for detected threats*

---

## 🔮 Future Enhancements

- [ ] Multi-camera support
- [ ] Mobile app integration
- [ ] Cloud deployment options
- [ ] Advanced RF signal analysis
- [ ] Drone trajectory prediction
- [ ] Integration with counter-drone systems
- [ ] Support for thermal cameras
- [ ] Edge device deployment (Raspberry Pi, Jetson Nano)

---

## ⚠️ Disclaimer

This system is intended for research, educational, and legitimate security purposes only. Users are responsible for ensuring compliance with local laws and regulations regarding surveillance, privacy, and radio frequency monitoring. The authors assume no liability for misuse of this software.

---

## 📞 Support

For issues, questions, or suggestions:
- Open an issue on GitHub
- Email: shivamjsingh2112@gmail.com

---

**⭐ If you find this project useful, please star the repository!**

