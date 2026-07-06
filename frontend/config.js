// Configuration for IoT Drone Defense System
const CONFIG = {
    // Email Alert Configuration
    email: {
        // Email will be entered by user on first use
        defaultRecipient: '',  // Leave empty for user entry
        
        // Alert cooldown period (milliseconds)
        // 60000 = 1 minute between alerts
        cooldownPeriod: 60000,
        
        // Enable automatic email alerts
        autoSendAlerts: true
    },
    
    // Detection Configuration
    detection: {
        // Confidence threshold (0.0 - 1.0)
        confidenceThreshold: 0.6,
        
        // NMS threshold (0.0 - 1.0)
        nmsThreshold: 0.5,
        
        // Detection FPS
        fps: 3,
        
        // Temporal filtering frames
        temporalFrames: 3,
        
        // Active model: 'coco', 'yolo', or 'hybrid'
        activeModel: 'hybrid',
        
        // Show all detected objects (not just threats)
        showAllObjects: true,
        
        // Unique threat timeout (milliseconds)
        // After this time, same threat can trigger alert again
        // 300000 = 5 minutes
        uniqueThreatTimeout: 300000
    },
    
    // Threat Objects to Monitor (these trigger alerts)
    threatObjects: [
        'person',
        'car',
        'truck',
        'bus',
        'motorcycle',
        'airplane',
        'drone',
        'bird'
    ],
    
    // Note: System will DETECT and DISPLAY all objects,
    // but only the above objects will trigger email alerts
    
    // Severity Thresholds
    severity: {
        critical: {
            objects: ['drone', 'airplane'],
            minConfidence: 0.75
        },
        high: {
            objects: ['person'],
            minConfidence: 0.80
        },
        medium: {
            objects: ['car', 'truck', 'bus', 'motorcycle'],
            minConfidence: 0.75
        }
    },
    
    // Push Notifications
    push: {
        enabled: true,
        requireInteraction: true
    },
    
    // Map Configuration
    map: {
        defaultLocation: {
            lat: 28.7041,  // Delhi, India (you can change this to your location)
            lng: 77.1025
        },
        zoom: 15,
        coverageRadius: 100 // meters
    },
    
    // Video Configuration
    video: {
        idealWidth: 1920,
        idealHeight: 1080,
        frameRate: 30
    },
    
    // Backend Server
    server: {
        // Email alert server
        url: 'http://localhost:3000',  // Email server on port 3000
        endpoints: {
            email: '/api/send-email'
        }
    }
};

// Export configuration
if (typeof module !== 'undefined' && module.exports) {
    module.exports = CONFIG;
}
