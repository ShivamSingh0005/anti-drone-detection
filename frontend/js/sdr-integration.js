// SDR Integration for Web-Based Surveillance
class SDRIntegration {
    constructor() {
        this.enabled = false;
        this.serverUrl = 'http://localhost:5002';
        this.rfDetections = [];
        this.updateInterval = null;
        this.stats = {
            totalDetections: 0,
            droneSignals: 0,
            commSignals: 0,
            lastUpdate: null
        };
        this.correlatedThreats = [];
    }

    // Initialize SDR system
    async initialize() {
        try {
            console.log('Initializing SDR integration...');
            
            // Check if SDR service is available
            const response = await fetch(`${this.serverUrl}/api/sdr/status`);
            const status = await response.json();
            
            this.enabled = status.enabled;
            
            if (this.enabled) {
                console.log('✓ SDR system initialized');
                console.log(`Mode: ${status.mode}`);
                console.log(`Hardware: ${status.hardware_available ? 'Available' : 'Simulator'}`);
                
                // Start periodic updates
                this.startPeriodicUpdates();
                
                return true;
            } else {
                console.log('⚠️  SDR system not active');
                return false;
            }
        } catch (error) {
            console.error('SDR initialization failed:', error);
            console.log('⚠️  SDR service not available - continuing without RF detection');
            return false;
        }
    }

    // Start periodic updates
    startPeriodicUpdates() {
        if (this.updateInterval) {
            clearInterval(this.updateInterval);
        }

        this.updateInterval = setInterval(async () => {
            await this.fetchDetections();
        }, 3000); // Update every 3 seconds

        console.log('✓ SDR periodic updates started');
    }

    // Stop periodic updates
    stopPeriodicUpdates() {
        if (this.updateInterval) {
            clearInterval(this.updateInterval);
            this.updateInterval = null;
        }
    }

    // Fetch recent RF detections
    async fetchDetections() {
        try {
            const response = await fetch(`${this.serverUrl}/api/sdr/detections?limit=20`);
            const data = await response.json();
            
            this.rfDetections = data.detections || [];
            this.stats.totalDetections = data.count || 0;
            this.stats.lastUpdate = new Date().toISOString();
            
            // Count by type
            this.stats.droneSignals = this.rfDetections.filter(d => 
                d.band === 'drone_control' || d.band === 'drone_video'
            ).length;
            
            this.stats.commSignals = this.rfDetections.filter(d => 
                d.band === 'walkie_talkie' || d.band === 'cellular'
            ).length;
            
            return this.rfDetections;
        } catch (error) {
            console.error('Failed to fetch RF detections:', error);
            return [];
        }
    }

    // Correlate visual and RF detections
    async correlateThreats(visualDetections) {
        if (!this.enabled || visualDetections.length === 0) {
            return [];
        }

        try {
            const response = await fetch(`${this.serverUrl}/api/sdr/correlate`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    visual_detections: visualDetections
                })
            });

            const data = await response.json();
            this.correlatedThreats = data.correlated_threats || [];
            
            return this.correlatedThreats;
        } catch (error) {
            console.error('Failed to correlate threats:', error);
            return [];
        }
    }

    // Get recent RF detections
    getRecentDetections(limit = 10) {
        return this.rfDetections.slice(-limit);
    }

    // Get RF detections by band
    getDetectionsByBand(band) {
        return this.rfDetections.filter(d => d.band === band);
    }

    // Check if drone RF signals detected
    hasDroneSignals() {
        return this.rfDetections.some(d => 
            d.band === 'drone_control' || d.band === 'drone_video'
        );
    }

    // Check if communication signals detected
    hasCommunicationSignals() {
        return this.rfDetections.some(d => 
            d.band === 'walkie_talkie' || d.band === 'cellular'
        );
    }

    // Get threat level based on RF detections
    getRFThreatLevel() {
        if (this.rfDetections.length === 0) {
            return 'NONE';
        }

        const highThreatDetections = this.rfDetections.filter(d => 
            d.threat_level === 'HIGH' || d.threat_level === 'CRITICAL'
        );

        if (highThreatDetections.length > 0) {
            return 'HIGH';
        }

        const mediumThreatDetections = this.rfDetections.filter(d => 
            d.threat_level === 'MEDIUM'
        );

        if (mediumThreatDetections.length > 0) {
            return 'MEDIUM';
        }

        return 'LOW';
    }

    // Get statistics
    getStatistics() {
        return {
            ...this.stats,
            enabled: this.enabled,
            recentDetections: this.rfDetections.length,
            threatLevel: this.getRFThreatLevel(),
            correlatedThreats: this.correlatedThreats.length
        };
    }

    // Format frequency for display
    formatFrequency(freq) {
        if (freq >= 1e9) {
            return `${(freq / 1e9).toFixed(3)} GHz`;
        } else if (freq >= 1e6) {
            return `${(freq / 1e6).toFixed(1)} MHz`;
        } else if (freq >= 1e3) {
            return `${(freq / 1e3).toFixed(1)} kHz`;
        } else {
            return `${freq.toFixed(0)} Hz`;
        }
    }

    // Get band name for display
    getBandName(band) {
        const bandNames = {
            'drone_control': '🚁 Drone Control',
            'drone_video': '📹 Drone Video',
            'wifi': '📶 WiFi',
            'wifi_5g': '📶 WiFi 5G',
            'cellular': '📱 Cellular',
            'walkie_talkie': '📻 Radio',
            'unknown': '❓ Unknown'
        };
        return bandNames[band] || band;
    }

    // Get threat color
    getThreatColor(level) {
        const colors = {
            'CRITICAL': '#ff0000',
            'HIGH': '#ff4444',
            'MEDIUM': '#ff8800',
            'LOW': '#ffaa00',
            'NONE': '#00ff88'
        };
        return colors[level] || '#888888';
    }

    // Create RF detection summary HTML
    createDetectionSummaryHTML() {
        if (!this.enabled) {
            return '<p style="color: #888;">SDR not available</p>';
        }

        if (this.rfDetections.length === 0) {
            return '<p style="color: #00ff88;">No RF signals detected</p>';
        }

        let html = '<div style="font-size: 0.9rem;">';
        
        // Group by band
        const byBand = {};
        this.rfDetections.forEach(d => {
            if (!byBand[d.band]) {
                byBand[d.band] = [];
            }
            byBand[d.band].push(d);
        });

        // Display each band
        for (const [band, detections] of Object.entries(byBand)) {
            const bandName = this.getBandName(band);
            const count = detections.length;
            const maxPower = Math.max(...detections.map(d => d.power_db));
            
            html += `
                <div style="margin: 5px 0; padding: 5px; background: rgba(0,0,0,0.3); border-radius: 5px;">
                    <strong>${bandName}</strong>: ${count} signal(s)<br>
                    <span style="font-size: 0.8rem; color: #a0c4a0;">
                        Max Power: ${maxPower.toFixed(1)} dB
                    </span>
                </div>
            `;
        }

        html += '</div>';
        return html;
    }

    // Create correlated threats HTML
    createCorrelatedThreatsHTML() {
        if (this.correlatedThreats.length === 0) {
            return '';
        }

        let html = '<div style="margin-top: 10px; padding: 10px; background: rgba(255,0,0,0.2); border: 2px solid #ff4444; border-radius: 8px;">';
        html += '<h4 style="margin: 0 0 10px 0; color: #ff4444;">⚠️ CORRELATED THREATS</h4>';

        this.correlatedThreats.forEach(threat => {
            html += `
                <div style="margin: 5px 0; padding: 8px; background: rgba(0,0,0,0.5); border-radius: 5px;">
                    <strong style="color: #ff4444;">${threat.threat_type}</strong><br>
                    <span style="font-size: 0.85rem; color: #ffaa00;">
                        Confidence: ${threat.confidence}<br>
                        Evidence: ${threat.evidence.join(', ')}
                    </span>
                </div>
            `;
        });

        html += '</div>';
        return html;
    }

    // Manual scan
    async manualScan(startFreq = 2.4e9, endFreq = 2.5e9) {
        try {
            const response = await fetch(`${this.serverUrl}/api/sdr/scan`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    start_freq: startFreq,
                    end_freq: endFreq
                })
            });

            const data = await response.json();
            
            if (data.success) {
                console.log(`Manual scan complete: ${data.count} signals found`);
                return data.detections;
            } else {
                console.error('Manual scan failed:', data.error);
                return [];
            }
        } catch (error) {
            console.error('Manual scan error:', error);
            return [];
        }
    }

    // Cleanup
    cleanup() {
        this.stopPeriodicUpdates();
        console.log('✓ SDR integration cleaned up');
    }
}

// Export
if (typeof module !== 'undefined' && module.exports) {
    module.exports = SDRIntegration;
}
