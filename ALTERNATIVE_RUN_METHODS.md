# Alternative Ways to Run NSE Option Chain Analyzer

Since PyInstaller is having compatibility issues with Python 3.13, here are **3 easy alternative methods** to run the application:

---

## ✅ Method 1: Double-Click Batch File (Easiest!)

### Steps:
1. **Double-click** `RUN_APP.bat`
2. The application will start automatically!

### What it does:
- Checks if Python is installed
- Installs missing dependencies automatically
- Launches the application

### Requirements:
- Python 3.6+ installed
- Internet connection (first run only)

---

## ✅ Method 2: PowerShell Script

### Steps:
1. Right-click `RUN_APP.ps1`
2. Select "Run with PowerShell"
3. Application starts!

### If you get execution policy error:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```
Then try again.

---

## ✅ Method 3: Direct Python Command

### Steps:
1. Open Command Prompt in this folder
2. Run:
```cmd
python NSE_Option_Chain_Analyzer.py
```

### First time setup:
```cmd
pip install -r requirements.txt
python NSE_Option_Chain_Analyzer.py
```

---

## 📦 Method 4: Create Desktop Shortcut

### Steps:
1. Right-click `RUN_APP.bat`
2. Select "Send to" → "Desktop (create shortcut)"
3. Rename shortcut to "NSE Option Chain Analyzer"
4. Double-click shortcut to run!

---

## 🔧 Method 5: Use Auto-Py-To-Exe (GUI Tool)

If you still want an .exe file, use this alternative tool:

### Steps:
1. Install auto-py-to-exe:
```cmd
pip install auto-py-to-exe
```

2. Launch the GUI:
```cmd
auto-py-to-exe
```

3. Configure:
   - **Script Location:** Browse to `NSE_Option_Chain_Analyzer.py`
   - **One File:** Yes
   - **Console Window:** Window Based (hide the console)
   - **Icon:** Browse to `nse_logo.ico`
   
4. Click "CONVERT .PY TO .EXE"

5. Find your .exe in the `output` folder

---

## 🐍 Method 6: Use Python Launcher (Windows)

If you have multiple Python versions:

```cmd
py -3 NSE_Option_Chain_Analyzer.py
```

Or specify exact version:
```cmd
py -3.11 NSE_Option_Chain_Analyzer.py
```

---

## 💡 Recommended Method

**For daily use:** Method 1 (RUN_APP.bat) or Method 4 (Desktop Shortcut)

**Why?**
- No .exe build issues
- Always uses latest code
- Easy to update
- Faster startup
- Smaller file size

---

## 🔍 Troubleshooting

### "Python is not recognized"
**Solution:** Install Python from https://python.org/downloads/
- Check "Add Python to PATH" during installation

### "pip is not recognized"
**Solution:** 
```cmd
python -m pip install -r requirements.txt
```

### "Module not found" error
**Solution:**
```cmd
pip install -r requirements.txt
```

### Application won't start
**Solution:**
1. Open Command Prompt
2. Run: `python NSE_Option_Chain_Analyzer.py`
3. Check error messages
4. Install missing modules

---

## 📋 Dependencies

The application needs these Python packages:
- pandas
- requests
- tksheet
- brotli
- win10toast (Windows 10/11 only)

All are installed automatically when using `RUN_APP.bat`

---

## 🎯 Quick Start Guide

### First Time:
1. Install Python (if not installed)
2. Double-click `RUN_APP.bat`
3. Wait for dependencies to install
4. Application starts!

### Every Time After:
1. Double-click `RUN_APP.bat`
2. Application starts immediately!

---

## 🚀 Performance Comparison

| Method | Startup Time | File Size | Updates |
|--------|-------------|-----------|---------|
| .exe file | 10-30 sec | 45 MB | Manual |
| Python script | 2-5 sec | <1 MB | Automatic |
| Batch file | 2-5 sec | <1 KB | Automatic |

**Winner:** Batch file method! ✨

---

## 📝 Creating a Professional Shortcut

### Steps:
1. Right-click `RUN_APP.bat`
2. Create shortcut
3. Right-click shortcut → Properties
4. Click "Change Icon"
5. Browse to `nse_logo.ico`
6. Click OK
7. Rename to "NSE Option Chain Analyzer"
8. Move to Desktop

Now you have a professional-looking shortcut! 🎨

---

## 🔐 Security Note

Running Python scripts directly is actually **more secure** than .exe files because:
- Source code is visible
- No false antivirus alerts
- No executable packing/unpacking
- Easier to audit

---

## 💾 Backup Your Settings

The application creates these files:
- `NSE-OCA.ini` - Your settings
- `NSE-OCA.log` - Debug log (if enabled)

Keep these files to preserve your preferences!

---

## 🎓 For Advanced Users

### Create a Virtual Environment:
```cmd
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
python NSE_Option_Chain_Analyzer.py
```

### Run in Background:
```cmd
start /B python NSE_Option_Chain_Analyzer.py
```

### Run with Logging:
```cmd
python NSE_Option_Chain_Analyzer.py > app.log 2>&1
```

---

## ✨ Summary

**Best Method:** Use `RUN_APP.bat` - it's simple, fast, and reliable!

**No .exe needed!** The batch file works just as well and is easier to maintain.

---

## 📞 Still Having Issues?

1. Check Python is installed: `python --version`
2. Check pip works: `pip --version`
3. Install dependencies: `pip install -r requirements.txt`
4. Run directly: `python NSE_Option_Chain_Analyzer.py`
5. Check error messages

---

**Happy Trading! 📈**
