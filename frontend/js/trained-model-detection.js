// Trained 4-Class YOLO Model Detection
// Uses the actual trained model with 92.96% mAP@0.5
class TrainedModelDetection {
    constructor() {
        this.mlServiceUrl = 'http://localhost:5001';
        this.isModelReady = false;
        this.modelInfo = null;
        this.detectionThreshold = 0.5;
        this.iouThreshold = 0.45;
        this.lastDetectionTime = 0;
        this.detectionInterval = 500; // ms between detections
        
        // Class colors based on threat level
        this.classColors = {
            'Animal': '#00ff88',      // Green - Low threat
            'Forest': '#00aa44',      // Dark green - Environment
            'Militant': '#ff4444',    // Red - High threat
            'UAV-Drone': '#ff0000'    // Bright red - Critical threat
        };
        
        // Threat levels
        this.threatLevels = {
            'Animal': 'MEDIUM',
            'Forest': 'LOW',
            'Militant': 'CRITICAL',
            'UAV-Drone': 'CRITICAL'
        };
    }

    // Initialize and check ML service
    async initialize() {
        try {
            console.log('Connecting to trained model service...');
            
            const response = await fetch(`${this.mlServiceUrl}/health`);
            const data = await response.json();
            
            if (data.model_loaded) {
                this.isModelReady = true;
                this.modelInfo = data;
                console.log('✓ Trained 4-class model ready!');
                console.log(`✓ Overall mAP@0.5: ${data.accuracy.overall_map50}%`);
                console.log(`✓ Classes: ${Object.values(data.classes).join(', ')}`);
                return true;
            } else {
                console.error('✗ Model not loaded on server');
                return false;
            }
        } catch (error) {
            console.error('✗ Cannot connect to ML service:', error);
            console.log('Make sure to run: python edge_system/ml_service.py');
            return false;
        }
    }

    // Detect objects in video frame
    async detect(videoElement, canvasElement) {
        if (!this.isModelReady) {
            console.warn('Model not ready');
            return [];
        }

        // Throttle detection rate
        const now = Date.now();
        if (now - this.lastDetectionTime < this.detectionInterval) {
            return [];
        }
        this.lastDetectionTime = now;

        try {
            // Capture frame from video
            const canvas = document.createElement('canvas');
            canvas.width = videoElement.videoWidth;
            canvas.height = videoElement.videoHeight;
            const ctx = canvas.getContext('2d');
            ctx.drawImage(videoElement, 0, 0);
            
            // Convert to base64
            const imageData = canvas.toDataURL('image/jpeg', 0.8);
            
            // Send to ML service
            const response = await fetch(`${this.mlServiceUrl}/detect`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    image: imageData,
                    confidence: this.detectionThreshold,
                    iou: this.iouThreshold
                })
            });
            
            const result = await response.json();
            
            if (result.success) {
                // Draw detections
                if (canvasElement) {
                    this.drawDetections(canvasElement, videoElement, result.detections);
                }
                
                return result.detections;
            } else {
                console.error('Detection failed:', result.error);
                return [];
            }
            
        } catch (error) {
            console.error('Detection error:', error);
            return [];
        }
    }

    // Draw detections on canvas
    drawDetections(canvas, video, detections) {
        const ctx = canvas.getContext('2d');
        
        canvas.width = video.videoWidth;
        canvas.height = video.videoHeight;
        ctx.clearRect(0, 0, canvas.width, canvas.height);

        detections.forEach(detection => {
            const [x, y, width, height] = detection.bbox;
            const color = this.classColors[detection.class] || '#00ff88';
            const threatLevel = this.threatLevels[detection.class] || 'LOW';
            
            // Draw semi-transparent fill
            ctx.fillStyle = this.hexToRgba(color, 0.1);
            ctx.fillRect(x, y, width, height);
            
            // Draw border
            ctx.strokeStyle = color;
            ctx.lineWidth = 3;
            ctx.strokeRect(x, y, width, height);

            // Draw corner brackets
            this.drawCornerBrackets(ctx, x, y, width, height, color);

            // Label with model accuracy
            const label = `${detection.class} ${detection.confidence}%`;
            const accuracyLabel = `AP50: ${detection.model_accuracy.ap50}%`;
            
            // Label background
            ctx.font = 'bold 16px Arial';
            const textWidth = Math.max(
                ctx.measureText(label).width,
                ctx.measureText(accuracyLabel).width
            );
            
            ctx.fillStyle = 'rgba(0, 0, 0, 0.8)';
            ctx.fillRect(x, y > 50 ? y - 50 : y + height + 5, textWidth + 15, 45);
            
            // Main label
            ctx.fillStyle = color;
            ctx.fillText(label, x + 5, y > 50 ? y - 30 : y + height + 20);
            
            // Accuracy label
            ctx.font = '12px Arial';
            ctx.fillStyle = '#aaaaaa';
            ctx.fillText(accuracyLabel, x + 5, y > 50 ? y - 12 : y + height + 38);
            
            // Threat level badge
            if (threatLevel !== 'LOW') {
                ctx.fillStyle = 'rgba(0, 0, 0, 0.9)';
                ctx.fillRect(x, y + height - 28, 100, 23);
                ctx.fillStyle = color;
                ctx.font = 'bold 14px Arial';
                ctx.fillText(`⚠ ${threatLevel}`, x + 5, y + height - 10);
            }
        });
    }

    // Helper: Convert hex to rgba
    hexToRgba(hex, alpha) {
        const r = parseInt(hex.slice(1, 3), 16);
        const g = parseInt(hex.slice(3, 5), 16);
        const b = parseInt(hex.slice(5, 7), 16);
        return `rgba(${r}, ${g}, ${b}, ${alpha})`;
    }

    // Helper: Draw corner brackets
    drawCornerBrackets(ctx, x, y, width, height, color) {
        const cornerLength = Math.min(25, width / 4, height / 4);
        ctx.strokeStyle = color;
        ctx.lineWidth = 5;
        
        // Top-left
        ctx.beginPath();
        ctx.moveTo(x + cornerLength, y);
        ctx.lineTo(x, y);
        ctx.lineTo(x, y + cornerLength);
        ctx.stroke();
        
        // Top-right
        ctx.beginPath();
        ctx.moveTo(x + width - cornerLength, y);
        ctx.lineTo(x + width, y);
        ctx.lineTo(x + width, y + cornerLength);
        ctx.stroke();
        
        // Bottom-left
        ctx.beginPath();
        ctx.moveTo(x, y + height - cornerLength);
        ctx.lineTo(x, y + height);
        ctx.lineTo(x + cornerLength, y + height);
        ctx.stroke();
        
        // Bottom-right
        ctx.beginPath();
        ctx.moveTo(x + width - cornerLength, y + height);
        ctx.lineTo(x + width, y + height);
        ctx.lineTo(x + width, y + height - cornerLength);
        ctx.stroke();
    }

    // Get model information
    getModelInfo() {
        return this.modelInfo;
    }

    // Set detection threshold
    setThreshold(threshold) {
        this.detectionThreshold = Math.max(0, Math.min(1, threshold));
    }

    // Set IOU threshold
    setIouThreshold(threshold) {
        this.iouThreshold = Math.max(0, Math.min(1, threshold));
    }

    // Calculate overall threat level
    calculateThreatLevel(detections) {
        if (detections.length === 0) return 'LOW';
        
        const hasCritical = detections.some(d => 
            this.threatLevels[d.class] === 'CRITICAL'
        );
        
        if (hasCritical) return 'CRITICAL';
        
        const hasMedium = detections.some(d => 
            this.threatLevels[d.class] === 'MEDIUM'
        );
        
        if (hasMedium) return 'MEDIUM';
        
        return 'LOW';
    }
}

// Export
if (typeof module !== 'undefined' && module.exports) {
    module.exports = TrainedModelDetection;
}
