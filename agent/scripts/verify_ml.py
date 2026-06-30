import torch
import platform
import sys

def verify_setup():
    print("--- System Information ---")
    print(f"OS: {platform.system()} {platform.release()}")
    print(f"Architecture: {platform.machine()}")
    print(f"Python Version: {sys.version}")
    
    print("\n--- PyTorch Information ---")
    print(f"PyTorch Version: {torch.__version__}")
    
    # Check for MPS (Metal Performance Shaders) support
    mps_available = torch.backends.mps.is_available()
    print(f"MPS (GPU Acceleration) Available: {mps_available}")
    
    if mps_available:
        print("Testing MPS acceleration...")
        try:
            # Create a tensor on the MPS device
            device = torch.device("mps")
            x = torch.ones(5, device=device)
            y = x * 2
            print(f"Successfully ran tensor operation on: {y.device}")
            print(f"Result: {y}")
        except Exception as e:
            print(f"Error testing MPS: {e}")
    else:
        print("MPS is not available. GPU acceleration might not be configured correctly.")

if __name__ == "__main__":
    verify_setup()
