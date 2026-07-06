"""
Test RTL-SDR Hardware Detection
Quick script to verify RTL-SDR is connected and working
"""

print("=" * 60)
print("RTL-SDR HARDWARE TEST")
print("=" * 60)

# Test 1: Check if pyrtlsdr is installed
print("\n[1/3] Checking pyrtlsdr library...")
try:
    from rtlsdr import RtlSdr
    print("✓ pyrtlsdr library is installed")
    LIBRARY_AVAILABLE = True
except ImportError as e:
    print("✗ pyrtlsdr library NOT installed")
    print(f"Error: {e}")
    print("\nTo install:")
    print("  pip install pyrtlsdr")
    LIBRARY_AVAILABLE = False

# Test 2: Try to initialize RTL-SDR
if LIBRARY_AVAILABLE:
    print("\n[2/3] Attempting to connect to RTL-SDR device...")
    try:
        sdr = RtlSdr()
        print("✓ RTL-SDR device found and connected!")
        
        # Get device info
        print("\n[3/3] Device Information:")
        print(f"  Sample Rate: {sdr.sample_rate / 1e6:.2f} MHz")
        print(f"  Center Frequency: {sdr.center_freq / 1e6:.2f} MHz")
        print(f"  Gain: {sdr.gain}")
        
        # Test reading samples
        print("\n[4/4] Testing sample reading...")
        samples = sdr.read_samples(256 * 1024)
        print(f"✓ Successfully read {len(samples)} samples")
        
        # Calculate signal strength
        import numpy as np
        power = np.abs(samples) ** 2
        avg_power = np.mean(power)
        max_power = np.max(power)
        print(f"  Average Power: {10 * np.log10(avg_power + 1e-10):.2f} dB")
        print(f"  Max Power: {10 * np.log10(max_power + 1e-10):.2f} dB")
        
        sdr.close()
        
        print("\n" + "=" * 60)
        print("✅ RTL-SDR HARDWARE TEST PASSED!")
        print("=" * 60)
        print("\nYour RTL-SDR is working correctly!")
        print("The system will automatically use hardware mode.")
        print("\nNext steps:")
        print("1. Run: START_WITH_SDR.bat")
        print("2. System will use real RTL-SDR hardware")
        print("3. You'll see real RF signals!")
        
    except Exception as e:
        print("✗ Failed to connect to RTL-SDR device")
        print(f"Error: {e}")
        print("\nPossible issues:")
        print("1. RTL-SDR not plugged in")
        print("2. Drivers not installed (use Zadig on Windows)")
        print("3. Device in use by another program")
        print("4. USB port issue - try different port")
        print("\nTroubleshooting:")
        print("- Windows: Install drivers with Zadig")
        print("- Linux: sudo apt-get install rtl-sdr")
        print("- Check: Device Manager (Windows) or lsusb (Linux)")
else:
    print("\n" + "=" * 60)
    print("⚠️  INSTALL REQUIRED")
    print("=" * 60)
    print("\nInstall pyrtlsdr:")
    print("  pip install pyrtlsdr")
    print("\nThen run this test again.")

print("\n" + "=" * 60)
