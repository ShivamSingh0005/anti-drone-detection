"""
SDR Service for Web-Based Surveillance System
Provides RF signal detection via HTTP API
"""

from flask import Flask, jsonify, request
from flask_cors import CORS
import threading
import queue
import time
from datetime import datetime
import json
from pathlib import Path

app = Flask(__name__)
CORS(app)

# Global state
sdr_enabled = False
sdr_system = None
detection_queue = queue.Queue(maxsize=100)
latest_detections = []
stats = {
    'total_scans': 0,
    'total_detections': 0,
    'active': False,
    'last_scan': None
}

# Try to import SDR library
try:
    from rtlsdr import RtlSdr
    import numpy as np
    SDR_AVAILABLE = True
    print("✓ RTL-SDR library available")
except ImportError:
    SDR_AVAILABLE = False
    print("⚠️  RTL-SDR library not available - running in simulation mode")


class SDRSimulator:
    """Simulates SDR for demo purposes when hardware not available"""
    
    def __init__(self):
        self.center_freq = 2.4e9
        self.sample_rate = 2.4e6
        self.gain = 'auto'
        self.running = False
        
    def initialize(self):
        print("✓ SDR Simulator initialized (demo mode)")
        return True
    
    def scan_frequency_band(self, start_freq, end_freq, step=10e6):
        """Simulate frequency scanning"""
        import random
        detections = []
        
        # Randomly generate some detections for demo
        if random.random() < 0.3:  # 30% chance of detection
            num_signals = random.randint(1, 3)
            for _ in range(num_signals):
                freq = random.uniform(start_freq, end_freq)
                power = random.uniform(-70, -40)
                
                # Determine band
                band = 'unknown'
                if 2.4e9 <= freq <= 2.5e9:
                    band = 'drone_control' if random.random() < 0.5 else 'wifi'
                elif 5.7e9 <= freq <= 5.9e9:
                    band = 'drone_video'
                elif 400e6 <= freq <= 470e6:
                    band = 'walkie_talkie'
                
                detections.append({
                    'frequency': freq,
                    'power_db': power,
                    'band': band,
                    'timestamp': datetime.now().isoformat()
                })
        
        return detections
    
    def continuous_scan(self):
        """Continuous scanning simulation"""
        self.running = True
        
        freq_bands = {
            'drone_control': (2.4e9, 2.5e9),
            'drone_video': (5.7e9, 5.9e9),
            'wifi': (2.4e9, 2.5e9),
            'walkie_talkie': (400e6, 470e6)
        }
        
        while self.running:
            for band_name, (start, end) in freq_bands.items():
                if not self.running:
                    break
                    
                detections = self.scan_frequency_band(start, end)
                
                for det in detections:
                    det['threat_level'] = self.assess_threat_level(det)
                    try:
                        detection_queue.put_nowait(det)
                    except queue.Full:
                        pass
            
            time.sleep(2)  # Scan every 2 seconds
    
    def assess_threat_level(self, detection):
        """Assess threat level"""
        band = detection.get('band', 'unknown')
        power = detection['power_db']
        
        if band in ['drone_control', 'drone_video'] and power > -50:
            return 'HIGH'
        elif band == 'walkie_talkie' and power > -55:
            return 'MEDIUM'
        else:
            return 'LOW'
    
    def stop(self):
        self.running = False
    
    def close(self):
        self.stop()


class SDRRealSystem:
    """Real SDR system using RTL-SDR hardware"""
    
    def __init__(self):
        self.sdr = None
        self.center_freq = 433e6  # 433 MHz - within RTL-SDR range
        self.sample_rate = 2.4e6
        self.gain = 'auto'
        self.running = False
        self.threshold_db = -60
        
    def initialize(self):
        """Initialize RTL-SDR device"""
        try:
            self.sdr = RtlSdr()
            self.sdr.sample_rate = self.sample_rate
            self.sdr.center_freq = self.center_freq
            self.sdr.gain = self.gain
            print("✓ RTL-SDR device initialized")
            return True
        except Exception as e:
            print(f"✗ Failed to initialize RTL-SDR: {e}")
            return False
    
    def calculate_power_spectrum(self, samples):
        """Calculate power spectrum in dB"""
        fft_result = np.fft.fft(samples)
        fft_shifted = np.fft.fftshift(fft_result)
        power = np.abs(fft_shifted) ** 2
        power_db = 10 * np.log10(power + 1e-10)
        return power_db
    
    def scan_frequency_band(self, start_freq, end_freq, step=10e6):
        """Scan frequency band for signals"""
        detections = []
        current_freq = start_freq
        
        while current_freq <= end_freq:
            try:
                self.sdr.center_freq = current_freq
                time.sleep(0.15)  # Increased delay for stability
                
                samples = self.sdr.read_samples(256 * 1024)
                power_spectrum = self.calculate_power_spectrum(samples)
                max_power = np.max(power_spectrum)
                
                if max_power > self.threshold_db:
                    detection = {
                        'frequency': current_freq,
                        'power_db': float(max_power),
                        'timestamp': datetime.now().isoformat(),
                        'bandwidth': self.sample_rate
                    }
                    detections.append(detection)
            except Exception as e:
                print(f"⚠️  Error scanning {current_freq/1e6:.1f} MHz: {e}")
                # Continue to next frequency instead of crashing
            
            current_freq += step
        
        return detections
    
    def continuous_scan(self):
        """Continuous scanning"""
        self.running = True
        
        freq_bands = {
            'walkie_talkie': (400e6, 470e6),  # UHF radios
            'cellular_850': (850e6, 900e6),   # Cellular 850 MHz
            'fm_radio': (88e6, 108e6),        # FM radio
            'aviation': (118e6, 137e6)        # Aviation band
        }
        
        while self.running:
            for band_name, (start, end) in freq_bands.items():
                if not self.running:
                    break
                
                detections = self.scan_frequency_band(start, end)
                
                for det in detections:
                    det['band'] = band_name
                    det['threat_level'] = self.assess_threat_level(det)
                    try:
                        detection_queue.put_nowait(det)
                    except queue.Full:
                        pass
            
            time.sleep(1)
    
    def assess_threat_level(self, detection):
        """Assess threat level"""
        band = detection.get('band', 'unknown')
        power = detection['power_db']
        
        if band in ['drone_control', 'drone_video'] and power > -40:
            return 'HIGH'
        elif band == 'walkie_talkie' and power > -50:
            return 'MEDIUM'
        else:
            return 'LOW'
    
    def stop(self):
        self.running = False
    
    def close(self):
        if self.sdr:
            self.sdr.close()


def start_sdr_monitoring():
    """Start SDR monitoring in background thread"""
    global sdr_system, sdr_enabled, stats
    
    # Initialize SDR (real or simulated)
    if SDR_AVAILABLE:
        print("🔄 Attempting to use RTL-SDR hardware...")
        sdr_system = SDRRealSystem()
        if sdr_system.initialize():
            print("✅ RTL-SDR hardware initialized successfully!")
        else:
            print("⚠️  Hardware failed, falling back to simulator")
            sdr_system = SDRSimulator()
            sdr_system.initialize()
    else:
        print("⚠️  RTL-SDR library not available, using simulator")
        sdr_system = SDRSimulator()
        sdr_system.initialize()
    
    # Start monitoring thread
    def monitor():
        global stats
        stats['active'] = True
        sdr_system.continuous_scan()
        stats['active'] = False
    
    thread = threading.Thread(target=monitor, daemon=True)
    thread.start()
    sdr_enabled = True
    
    print("✓ SDR monitoring started")


def process_detections():
    """Process detection queue"""
    global latest_detections, stats
    
    while True:
        try:
            detection = detection_queue.get(timeout=1)
            
            # Add to latest detections
            latest_detections.append(detection)
            
            # Keep only last 50 detections
            if len(latest_detections) > 50:
                latest_detections = latest_detections[-50:]
            
            # Update stats
            stats['total_detections'] += 1
            stats['last_scan'] = datetime.now().isoformat()
            
        except queue.Empty:
            continue
        except Exception as e:
            print(f"Error processing detection: {e}")


# API Endpoints

@app.route('/api/sdr/status', methods=['GET'])
def get_status():
    """Get SDR system status"""
    return jsonify({
        'enabled': sdr_enabled,
        'hardware_available': SDR_AVAILABLE,
        'active': stats['active'],
        'total_scans': stats['total_scans'],
        'total_detections': stats['total_detections'],
        'last_scan': stats['last_scan'],
        'mode': 'hardware' if SDR_AVAILABLE and sdr_enabled else 'simulator'
    })


@app.route('/api/sdr/detections', methods=['GET'])
def get_detections():
    """Get recent RF detections"""
    limit = request.args.get('limit', 20, type=int)
    return jsonify({
        'detections': latest_detections[-limit:],
        'count': len(latest_detections)
    })


@app.route('/api/sdr/start', methods=['POST'])
def start_monitoring():
    """Start SDR monitoring"""
    global sdr_enabled
    
    if sdr_enabled:
        return jsonify({'success': False, 'message': 'SDR already running'})
    
    try:
        start_sdr_monitoring()
        return jsonify({'success': True, 'message': 'SDR monitoring started'})
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)})


@app.route('/api/sdr/stop', methods=['POST'])
def stop_monitoring():
    """Stop SDR monitoring"""
    global sdr_enabled, sdr_system
    
    if not sdr_enabled:
        return jsonify({'success': False, 'message': 'SDR not running'})
    
    try:
        if sdr_system:
            sdr_system.stop()
        sdr_enabled = False
        return jsonify({'success': True, 'message': 'SDR monitoring stopped'})
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)})


@app.route('/api/sdr/scan', methods=['POST'])
def manual_scan():
    """Perform manual frequency scan"""
    data = request.json
    start_freq = data.get('start_freq', 2.4e9)
    end_freq = data.get('end_freq', 2.5e9)
    
    if not sdr_system:
        return jsonify({'success': False, 'error': 'SDR not initialized'})
    
    try:
        detections = sdr_system.scan_frequency_band(start_freq, end_freq)
        return jsonify({
            'success': True,
            'detections': detections,
            'count': len(detections)
        })
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)})


@app.route('/api/sdr/correlate', methods=['POST'])
def correlate_threats():
    """Correlate visual and RF detections"""
    data = request.json
    visual_detections = data.get('visual_detections', [])
    
    # Get recent RF detections
    rf_detections = latest_detections[-10:]
    
    correlated = []
    
    # Check for drone correlation
    has_drone_visual = any('drone' in str(d.get('class', '')).lower() 
                          for d in visual_detections)
    has_drone_rf = any(d.get('band') in ['drone_control', 'drone_video'] 
                      for d in rf_detections)
    
    if has_drone_visual and has_drone_rf:
        correlated.append({
            'threat_type': 'UAV-Drone',
            'confidence': 'CRITICAL',
            'evidence': ['Visual detection', 'RF signature detected'],
            'timestamp': datetime.now().isoformat()
        })
    
    # Check for person with communication device
    has_person = any('person' in str(d.get('class', '')).lower() 
                    for d in visual_detections)
    has_comm_rf = any(d.get('band') in ['walkie_talkie', 'cellular'] 
                     for d in rf_detections)
    
    if has_person and has_comm_rf:
        correlated.append({
            'threat_type': 'Person with Communication Device',
            'confidence': 'HIGH',
            'evidence': ['Visual detection', 'Communication signal'],
            'timestamp': datetime.now().isoformat()
        })
    
    return jsonify({
        'correlated_threats': correlated,
        'visual_count': len(visual_detections),
        'rf_count': len(rf_detections)
    })


@app.route('/api/health', methods=['GET'])
def health_check():
    """Health check endpoint"""
    return jsonify({
        'status': 'healthy',
        'service': 'SDR Surveillance',
        'timestamp': datetime.now().isoformat()
    })


if __name__ == '__main__':
    print("=" * 60)
    print("SDR SURVEILLANCE SERVICE")
    print("=" * 60)
    print(f"Hardware Available: {SDR_AVAILABLE}")
    print(f"Mode: {'Hardware' if SDR_AVAILABLE else 'Simulator (Demo)'}")
    print("=" * 60)
    
    # Start detection processing thread
    processing_thread = threading.Thread(target=process_detections, daemon=True)
    processing_thread.start()
    
    # Auto-start SDR monitoring
    start_sdr_monitoring()
    
    # Start Flask server
    print("\nStarting SDR API server on port 5002...")
    print("API Endpoints:")
    print("  - GET  /api/sdr/status      - Get SDR status")
    print("  - GET  /api/sdr/detections  - Get recent detections")
    print("  - POST /api/sdr/start       - Start monitoring")
    print("  - POST /api/sdr/stop        - Stop monitoring")
    print("  - POST /api/sdr/scan        - Manual scan")
    print("  - POST /api/sdr/correlate   - Correlate threats")
    print("=" * 60)
    
    app.run(host='0.0.0.0', port=5002, debug=False)
