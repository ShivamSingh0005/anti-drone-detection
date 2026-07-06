#!/usr/bin/env python3
"""
ML Detection Service - Serves the trained 4-class YOLO model
Uses the actual trained model with 92.96% mAP@0.5
"""

from flask import Flask, request, jsonify
from flask_cors import CORS
import cv2
import numpy as np
import base64
from ultralytics import YOLO
import os
import sys

app = Flask(__name__)
CORS(app)

# Model configuration
MODEL_PATH = '../yolo_trained_model_surveillance_system-main/FINAL_4CLASS_MODEL/best_4class_model.pt'
CLASS_NAMES = {
    0: 'Animal',
    1: 'Forest',
    2: 'Militant',
    3: 'UAV-Drone'
}

# Model accuracy from training
MODEL_ACCURACY = {
    'overall_map50': 92.96,
    'overall_precision': 87.48,
    'overall_recall': 90.97,
    'Animal': {'ap50': 98.4, 'precision': 93.5, 'recall': 90.5},
    'Forest': {'ap50': 89.0, 'precision': 74.7, 'recall': 93.8},
    'Militant': {'ap50': 88.6, 'precision': 85.4, 'recall': 84.5},
    'UAV-Drone': {'ap50': 95.9, 'precision': 96.4, 'recall': 95.2}
}

# Load model
print("Loading trained 4-class YOLO model...")
try:
    model = YOLO(MODEL_PATH)
    print(f"✓ Model loaded successfully!")
    print(f"✓ Classes: {list(CLASS_NAMES.values())}")
    print(f"✓ Overall mAP@0.5: {MODEL_ACCURACY['overall_map50']}%")
except Exception as e:
    print(f"✗ Error loading model: {e}")
    print(f"✗ Model path: {MODEL_PATH}")
    model = None

@app.route('/health', methods=['GET'])
def health():
    """Health check endpoint"""
    return jsonify({
        'status': 'healthy',
        'model_loaded': model is not None,
        'model_path': MODEL_PATH,
        'classes': CLASS_NAMES,
        'accuracy': MODEL_ACCURACY
    })

@app.route('/detect', methods=['POST'])
def detect():
    """
    Detect objects in image using trained 4-class model
    
    Expected input: JSON with base64 encoded image
    Returns: List of detections with bounding boxes and confidence
    """
    if model is None:
        return jsonify({'error': 'Model not loaded'}), 500
    
    try:
        # Get image from request
        data = request.get_json()
        
        if 'image' not in data:
            return jsonify({'error': 'No image provided'}), 400
        
        # Decode base64 image
        image_data = data['image'].split(',')[1] if ',' in data['image'] else data['image']
        image_bytes = base64.b64decode(image_data)
        nparr = np.frombuffer(image_bytes, np.uint8)
        image = cv2.imdecode(nparr, cv2.IMREAD_COLOR)
        
        if image is None:
            return jsonify({'error': 'Invalid image data'}), 400
        
        # Get detection parameters
        conf_threshold = float(data.get('confidence', 0.5))
        iou_threshold = float(data.get('iou', 0.45))
        
        # Run detection
        results = model.predict(
            image,
            conf=conf_threshold,
            iou=iou_threshold,
            verbose=False
        )
        
        # Parse results
        detections = []
        for result in results:
            boxes = result.boxes
            for box in boxes:
                # Get box coordinates
                x1, y1, x2, y2 = box.xyxy[0].cpu().numpy()
                
                # Get class and confidence
                cls_id = int(box.cls[0].cpu().numpy())
                confidence = float(box.conf[0].cpu().numpy())
                class_name = CLASS_NAMES.get(cls_id, f'Unknown_{cls_id}')
                
                # Get class-specific accuracy
                class_accuracy = MODEL_ACCURACY.get(class_name, {})
                
                detection = {
                    'class': class_name,
                    'confidence': round(confidence * 100, 2),
                    'bbox': [
                        float(x1),
                        float(y1),
                        float(x2 - x1),  # width
                        float(y2 - y1)   # height
                    ],
                    'model_accuracy': {
                        'ap50': class_accuracy.get('ap50', 0),
                        'precision': class_accuracy.get('precision', 0),
                        'recall': class_accuracy.get('recall', 0)
                    }
                }
                detections.append(detection)
        
        return jsonify({
            'success': True,
            'detections': detections,
            'count': len(detections),
            'model_info': {
                'name': 'YOLOv8n 4-Class Surveillance',
                'overall_map50': MODEL_ACCURACY['overall_map50'],
                'classes': list(CLASS_NAMES.values())
            }
        })
        
    except Exception as e:
        print(f"Detection error: {e}")
        import traceback
        traceback.print_exc()
        return jsonify({'error': str(e)}), 500

@app.route('/model-info', methods=['GET'])
def model_info():
    """Get model information and accuracy metrics"""
    return jsonify({
        'model': 'YOLOv8n',
        'classes': CLASS_NAMES,
        'accuracy': MODEL_ACCURACY,
        'description': '4-Class Surveillance System trained on Animal, Forest, Militant, and UAV-Drone detection'
    })

if __name__ == '__main__':
    if model is None:
        print("\n" + "="*60)
        print("ERROR: Model could not be loaded!")
        print("="*60)
        print("\nPlease ensure:")
        print("1. The model file exists at:", MODEL_PATH)
        print("2. You have installed: pip install ultralytics")
        print("3. The model file is not corrupted")
        print("\n" + "="*60)
        sys.exit(1)
    
    print("\n" + "="*60)
    print("ML Detection Service Starting...")
    print("="*60)
    print(f"Model: YOLOv8n 4-Class Surveillance")
    print(f"Overall mAP@0.5: {MODEL_ACCURACY['overall_map50']}%")
    print(f"Classes: {', '.join(CLASS_NAMES.values())}")
    print(f"Server: http://localhost:5001")
    print("="*60 + "\n")
    
    app.run(host='0.0.0.0', port=5001, debug=False)
