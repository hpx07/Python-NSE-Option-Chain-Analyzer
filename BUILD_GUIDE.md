# NSE Option Chain Analyzer - Build Guide

This guide will help you create a standalone `.exe` file for the NSE Option Chain Analyzer.

## Prerequisites

1. **Python 3.6 or higher** installed on your system
   - Download from: https://www.python.org/downloads/
   - Make sure to check "Add Python to PATH" during installation

2. **Windows Operating System** (for creating .exe files)

## Quick Build (Recommended)

### Method 1: Using the Batch File (Easiest)

1. Open the project folder
2. Double-click `build.bat`
3. Wait for the build process to complete
4. Find your executable at: `dist\NSE_Option_Chain_Analyzer.exe`

### Method 2: Using Command Line

1. Open Command Prompt in the project folder
2. Run the following commands:

```cmd
pip install -r requirements.txt
pip install pyinstaller
pyinstaller NSE_OCA.spec
```

3. Find your executable at: `dist\NSE_Option_Chain_Analyzer.exe`

## Manual Build Steps

If you want to customize the build process:

### Step 1: Install Dependencies

```cmd
pip install -r requirements.txt
pip install pyinstaller
```

### Step 2: Build the Executable

**Option A: Using the spec file (Recommended)**
```cmd
pyinstaller NSE_OCA.spec
```

**Option B: Using command line arguments**
```cmd
pyinstaller --name=NSE_Option_Chain_Analyzer ^
            --onefile ^
            --windowed ^
            --icon=nse_logo.ico ^
            --add-data="nse_logo.png;." ^
            --add-data="nse_logo.ico;." ^
            --hidden-import=pandas ^
            --hidden-import=requests ^
            --hidden-import=tksheet ^
            --hidden-import=streamtologger ^
            --hidden-import=brotli ^
            --hidden-import=win10toast ^
            NSE_Option_Chain_Analyzer.py
```

### Step 3: Locate Your Executable

After successful build, you'll find:
- Executable: `dist\NSE_Option_Chain_Analyzer.exe`
- Build files: `build\` folder (can be deleted)
- Spec file: `NSE_Option_Chain_Analyzer.spec` (can be deleted)

## Build Options Explained

- `--onefile`: Creates a single executable file (no additional folders needed)
- `--windowed`: Hides the console window (GUI only)
- `--icon`: Sets the application icon
- `--add-data`: Includes image files in the executable
- `--hidden-import`: Ensures required modules are included

## Troubleshooting

### Issue: "pyinstaller is not recognized"
**Solution:** Install PyInstaller
```cmd
pip install pyinstaller
```

### Issue: "Python is not recognized"
**Solution:** Add Python to your system PATH or reinstall Python with "Add to PATH" option checked

### Issue: Missing modules error
**Solution:** Install all requirements
```cmd
pip install -r requirements.txt
```

### Issue: Build succeeds but exe doesn't run
**Solution:** Try building without `--onefile` flag for debugging:
```cmd
pyinstaller NSE_OCA.spec --onedir
```
This creates a folder with the exe and all dependencies, making it easier to identify issues.

### Issue: Antivirus blocks the executable
**Solution:** This is a false positive. Add an exception in your antivirus software or build with:
```cmd
pyinstaller --clean NSE_OCA.spec
```

## File Size Optimization

The default build creates a ~50-100MB executable. To reduce size:

1. Use UPX compression (already enabled in spec file)
2. Exclude unnecessary modules by editing `NSE_OCA.spec`
3. Use `--onedir` instead of `--onefile` (creates folder but smaller total size)

## Distribution

To distribute your application:

1. Copy `dist\NSE_Option_Chain_Analyzer.exe` to any location
2. The executable is standalone - no installation required
3. Users just need to double-click to run

## Advanced Customization

Edit `NSE_OCA.spec` file to customize:
- Hidden imports
- Data files
- Build options
- Compression settings
- Icon and metadata

## Testing the Executable

1. Navigate to `dist\` folder
2. Double-click `NSE_Option_Chain_Analyzer.exe`
3. The application should launch with the login window
4. Test all features to ensure everything works

## Clean Build

To perform a clean build (recommended if you encounter issues):

```cmd
rmdir /s /q build dist
del *.spec
pyinstaller NSE_OCA.spec
```

## Notes

- First run may take 30-60 seconds as PyInstaller extracts files
- The executable works on Windows 7, 8, 10, and 11
- No Python installation required on target machines
- Configuration files (NSE-OCA.ini) are created in the same folder as the exe

## Support

If you encounter issues:
1. Check the error messages in the console
2. Try a clean build
3. Ensure all dependencies are installed
4. Check PyInstaller documentation: https://pyinstaller.org/

---

**Build Date:** 2026-01-30
**Version:** 5.7
**Builder:** PyInstaller
