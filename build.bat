@echo off
echo ========================================
echo NSE Option Chain Analyzer - Build Script
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python from https://www.python.org/downloads/
    pause
    exit /b 1
)

echo [1/4] Checking dependencies...
python -m pip install --upgrade pip

echo.
echo [2/4] Installing required packages...
pip install -r requirements.txt
pip install pyinstaller

echo.
echo [3/4] Cleaning previous builds...
if exist build rmdir /s /q build
if exist dist rmdir /s /q dist
if exist NSE_Option_Chain_Analyzer.spec del NSE_Option_Chain_Analyzer.spec

echo.
echo [4/4] Building executable...
pyinstaller NSE_OCA.spec

echo.
if exist dist\NSE_Option_Chain_Analyzer.exe (
    echo ========================================
    echo BUILD SUCCESSFUL!
    echo ========================================
    echo.
    echo Executable created at: dist\NSE_Option_Chain_Analyzer.exe
    echo.
    echo You can now run the application by double-clicking:
    echo dist\NSE_Option_Chain_Analyzer.exe
    echo.
) else (
    echo ========================================
    echo BUILD FAILED!
    echo ========================================
    echo Please check the error messages above.
    echo.
)

pause
