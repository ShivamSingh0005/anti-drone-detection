# 🚀 Threat Detection System - Quick Start Guide

## ✅ System Status: RUNNING

Your threat detection website is now running!

### 🌐 Access the Website

Open your browser and go to:
**http://localhost:8080**

### 🎯 How to Use

1. **Open the website** in your browser (Chrome, Firefox, or Edge recommended)
2. **Click "Start Detection"** button to activate your webcam
3. **Allow camera access** when prompted by your browser
4. The AI will automatically detect threats in real-time!

### 🔧 Servers Running

- **Frontend (Website)**: http://localhost:8080
- **Backend API**: http://localhost:5000
- **Health Check**: http://localhost:5000/health

### 📧 Email Alerts Setup

1. Click the **"Set Email Address"** button in the control panel
2. Enter your email address
3. The system will automatically send alerts when threats are detected!

### 🎨 Features Available

- ✅ Real-time threat detection using AI
- ✅ Multiple detection models (COCO-SSD, YOLOv8, Hybrid)
- ✅ Live threat map with markers
- ✅ Email alerts for detected threats
- ✅ Threat heatmap visualization
- ✅ Detection statistics and analytics
- ✅ Snapshot capture
- ✅ Voice alerts (optional)

### 🛑 To Stop the System

Run these commands in PowerShell:
```powershell
# Stop all processes
Get-Process python | Where-Object {$_.MainWindowTitle -like "*http.server*"} | Stop-Process
Get-Process node | Stop-Process
```

Or simply close the terminal windows.

### 🔍 Troubleshooting

**Camera not working?**
- Make sure you allowed camera permissions in your browser
- Check if another application is using the camera
- Try refreshing the page

**Email alerts not working?**
- Configure your email in the backend/.env file
- Use Gmail with an App Password (not your regular password)

**Detection not starting?**
- Wait a few seconds for the AI models to load
- Check browser console (F12) for any errors
- Make sure you have a stable internet connection (models load from CDN)

### 📊 System Requirements

- Modern web browser (Chrome 90+, Firefox 88+, Edge 90+)
- Webcam or camera device
- Internet connection (for AI model loading)
- Node.js 14+ (already installed)

### 🎓 Detection Models

1. **COCO-SSD**: Fast, general object detection
2. **YOLOv8**: Advanced, accurate threat detection
3. **Hybrid Mode**: Combines both for best results (recommended)

---

**Enjoy your AI-powered threat detection system!** 🛡️
