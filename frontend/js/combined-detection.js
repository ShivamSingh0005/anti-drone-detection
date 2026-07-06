// Combined Detection System - Uses BOTH web models AND trained model
class CombinedDetectionSystem {
    constructor() {
        this.webDetector = null;  // Will be set to HybridDetectionSystem
        this.trainedDetector = null;  // Will be set to TrainedModelDetection
        this.isReady = false;
        this.webModelReady = false;
        this.trainedModelReady = false;
        this.threatCallback = null;  // Callback for threat detection
        this.alertedThreats = new Set();  // Track alerted threats
        this.alertTimeout = 60000;  // 60 seconds timeout for unique threats
    }

    // Initialize both detection systems
    async initialize(webDetector, trainedDetector) {
        this.webDetector = webDetector;
        this.trainedDetector = trainedDetector;
        
        // Check if web models are ready
        this.webModelReady = webDetector && (webDetector.isCocoLoaded || webDetector.isYoloLoaded);
        
        // Check if trained model is ready
        this.trainedModelReady = trainedDetector && trainedDetector.isModelReady;
        
        this.isReady = this.webModelReady || this.trainedModelReady;
        
        console.log('Combined Detection System:');
        console.log('  Web Models:', this.webModelReady ? '✓ Ready' : '✗ Not available');
        console.log('  Trained Model:', this.trainedModelReady ? '✓ Ready' : '✗ Not available');
        
        return this.isReady;
    }

    // Detect using BOTH models and combine results
    async detect(videoElement, canvasElement) {
        if (!this.isReady) {
            console.warn('Combined detection not ready');
            return [];
        }

        let allDetections = [];

        try {
            // Get detections from web models (everyday objects)
            if (this.webModelReady && this.webDetector) {
                const webDetections = await this.webDetector.detect(videoElement, null);
                
                // Add source tag
                webDetections.forEach(d => {
                    d.source = 'web';
                    d.modelName = 'COCO-SSD';
                });
                
                allDetections = allDetections.concat(webDetections);
            }

            // Get detections from trained model (specialized surveillance)
            if (this.trainedModelReady && this.trainedDetector) {
                const trainedDetections = await this.trainedDetector.detect(videoElement, null);
                
                // Convert format and add source tag
                trainedDetections.forEach(d => {
                    const converted = {
                        class: d.class,
                        score: d.confidence / 100,
                        bbox: d.bbox,
                        severity: this.trainedDetector.threatLevels[d.class] || 'LOW',
                        source: 'trained',
                        modelName: 'YOLOv8n-4Class',
                        modelAccuracy: d.model_accuracy
                    };
                    allDetections.push(converted);
                });
            }

            // Remove duplicate detections (same object detected by both models)
            const uniqueDetections = this.removeDuplicates(allDetections);

            // Check for threats and trigger callback
            this.checkForThreats(uniqueDetections);

            // Draw all detections
            if (canvasElement) {
                this.drawCombinedDetections(canvasElement, videoElement, uniqueDetections);
            }

            return uniqueDetections;

        } catch (error) {
            console.error('Combined detection error:', error);
            return [];
        }
    }

    // Remove duplicate detections
    removeDuplicates(detections) {
        const unique = [];
        
        for (const detection of detections) {
            // Check if this detection overlaps significantly with existing ones
            const isDuplicate = unique.some(existing => {
                // Only check for duplicates if same class
                if (existing.class !== detection.class) return false;
                
                // Calculate IoU (Intersection over Union)
                const iou = this.calculateIoU(existing.bbox, detection.bbox);
                
                // If IoU > 0.5, consider it a duplicate
                if (iou > 0.5) {
                    // Keep the one with higher confidence
                    if (detection.score > existing.score) {
                        // Replace existing with this one
                        const idx = unique.indexOf(existing);
                        unique[idx] = detection;
                    }
                    return true;
                }
                
                return false;
            });
            
            if (!isDuplicate) {
                unique.push(detection);
            }
        }
        
        return unique;
    }

    // Calculate Intersection over Union
    calculateIoU(bbox1, bbox2) {
        const [x1, y1, w1, h1] = bbox1;
        const [x2, y2, w2, h2] = bbox2;
        
        const xA = Math.max(x1, x2);
        const yA = Math.max(y1, y2);
        const xB = Math.min(x1 + w1, x2 + w2);
        const yB = Math.min(y1 + h1, y2 + h2);
        
        const interArea = Math.max(0, xB - xA) * Math.max(0, yB - yA);
        const box1Area = w1 * h1;
        const box2Area = w2 * h2;
        const unionArea = box1Area + box2Area - interArea;
        
        return interArea / unionArea;
    }

    // Draw combined detections
    drawCombinedDetections(canvas, video, detections) {
        const ctx = canvas.getContext('2d');
        
        canvas.width = video.videoWidth;
        canvas.height = video.videoHeight;
        ctx.clearRect(0, 0, canvas.width, canvas.height);

        detections.forEach(detection => {
            const [x, y, width, height] = detection.bbox;
            
            // Color based on source and severity
            let color = '#00ff88'; // Default green
            
            if (detection.source === 'trained') {
                // Trained model detections - use threat colors
                if (detection.severity === 'CRITICAL') color = '#ff0000';
                else if (detection.severity === 'HIGH') color = '#ff4444';
                else if (detection.severity === 'MEDIUM') color = '#ff8800';
                else color = '#00aa44';
            } else {
                // Web model detections - check if it's a threat object
                const threatObjects = ['person', 'car', 'truck', 'bus', 'motorcycle', 'airplane', 'bird'];
                if (threatObjects.includes(detection.class)) {
                    color = '#ffaa00'; // Yellow for potential threats
                } else {
                    color = '#00ff88'; // Green for normal objects
                }
            }
            
            // Draw semi-transparent fill
            ctx.fillStyle = this.hexToRgba(color, 0.08);
            ctx.fillRect(x, y, width, height);
            
            // Draw border
            ctx.strokeStyle = color;
            ctx.lineWidth = 3;
            ctx.strokeRect(x, y, width, height);

            // Draw corner brackets
            this.drawCornerBrackets(ctx, x, y, width, height, color);

            // Label
            const confidence = Math.round(detection.score * 100);
            const modelTag = detection.source === 'trained' ? '⭐' : '🌐';
            const label = `${modelTag} ${detection.class} ${confidence}%`;
            
            // Label background
            ctx.font = 'bold 16px Arial';
            const textWidth = ctx.measureText(label).width;
            ctx.fillStyle = 'rgba(0, 0, 0, 0.8)';
            ctx.fillRect(x, y > 30 ? y - 30 : y + height + 5, textWidth + 12, 25);
            
            // Label text
            ctx.fillStyle = color;
            ctx.fillText(label, x + 5, y > 30 ? y - 10 : y + height + 22);
            
            // Model accuracy badge for trained model
            if (detection.source === 'trained' && detection.modelAccuracy) {
                ctx.font = '11px Arial';
                ctx.fillStyle = '#aaaaaa';
                const accText = `AP50: ${detection.modelAccuracy.ap50}%`;
                ctx.fillText(accText, x + 5, y > 30 ? y - 32 : y + height + 38);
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
        const cornerLength = Math.min(20, width / 4, height / 4);
        ctx.strokeStyle = color;
        ctx.lineWidth = 4;
        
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

    // Get statistics
    getStatistics() {
        return {
            webModelReady: this.webModelReady,
            trainedModelReady: this.trainedModelReady,
            totalModels: (this.webModelReady ? 1 : 0) + (this.trainedModelReady ? 1 : 0)
        };
    }

    // Set threat detection callback
    onThreatDetected(callback) {
        this.threatCallback = callback;
        console.log('✓ Combined detector: Threat callback registered');
    }

    // Check for threats and trigger callback
    checkForThreats(detections) {
        if (!this.threatCallback) return;

        // Define threat objects
        const threatClasses = [
            'person', 'car', 'truck', 'bus', 'motorcycle', 'airplane', 'bird',
            'Animal', 'Militant', 'UAV-Drone'  // Trained model classes
        ];

        const threats = detections.filter(d => 
            threatClasses.some(tc => d.class.toLowerCase().includes(tc.toLowerCase())) && 
            d.score > 0.6
        );

        threats.forEach(threat => {
            const threatKey = `${threat.class}_${Math.round(threat.bbox[0])}_${Math.round(threat.bbox[1])}`;
            
            // Check if already alerted
            if (!this.alertedThreats.has(threatKey)) {
                this.alertedThreats.add(threatKey);
                
                // Remove from set after timeout
                setTimeout(() => {
                    this.alertedThreats.delete(threatKey);
                }, this.alertTimeout);

                // Determine severity
                let severity = 'LOW';
                if (threat.severity) {
                    severity = threat.severity;
                } else if (threat.score > 0.85) {
                    severity = 'HIGH';
                } else if (threat.score > 0.7) {
                    severity = 'MEDIUM';
                }

                // Trigger callback
                console.log('🚨 Combined detector: Threat detected -', threat.class, severity);
                this.threatCallback({
                    type: threat.class,
                    confidence: threat.score,
                    severity: severity,
                    source: threat.source || 'combined',
                    bbox: threat.bbox
                });
            }
        });
    }

    // Clear alerted threats
    clearAlertedThreats() {
        this.alertedThreats.clear();
        console.log('✓ Combined detector: Alerted threats cleared');
    }

    // Get model info
    getModelInfo() {
        return {
            alertedThreatsCount: this.alertedThreats.size,
            webModelReady: this.webModelReady,
            trainedModelReady: this.trainedModelReady
        };
    }
}

// Export
if (typeof module !== 'undefined' && module.exports) {
    module.exports = CombinedDetectionSystem;
}
