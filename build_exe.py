"""
Build script for creating NSE Option Chain Analyzer executable
"""
import os
import subprocess
import sys

def build_exe():
    """Build the executable using PyInstaller"""
    
    # PyInstaller command
    command = [
        'pyinstaller',
        '--name=NSE_Option_Chain_Analyzer',
        '--onefile',
        '--windowed',
        '--icon=nse_logo.ico',
        '--add-data=nse_logo.png;.',
        '--add-data=nse_logo.ico;.',
        '--hidden-import=pandas',
        '--hidden-import=requests',
        '--hidden-import=tksheet',
        '--hidden-import=streamtologger',
        '--hidden-import=brotli',
        '--hidden-import=win10toast',
        '--collect-all=tksheet',
        '--collect-all=pandas',
        'NSE_Option_Chain_Analyzer.py'
    ]
    
    print("Building executable...")
    print(f"Command: {' '.join(command)}")
    
    try:
        result = subprocess.run(command, check=True, capture_output=True, text=True)
        print(result.stdout)
        print("\n✓ Build completed successfully!")
        print(f"Executable location: dist\\NSE_Option_Chain_Analyzer.exe")
    except subprocess.CalledProcessError as e:
        print(f"✗ Build failed with error:")
        print(e.stderr)
        sys.exit(1)
    except FileNotFoundError:
        print("✗ PyInstaller not found. Installing...")
        subprocess.run([sys.executable, '-m', 'pip', 'install', 'pyinstaller'], check=True)
        print("Please run this script again.")
        sys.exit(1)

if __name__ == '__main__':
    build_exe()
