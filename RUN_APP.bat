@echo off
echo ========================================
echo NSE Option Chain Analyzer - Launcher
echo ========================================
echo.
echo Starting application...
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python from https://www.python.org/downloads/
    pause
    exit /b 1
)

REM Install dependencies if needed
echo Checking dependencies...
pip install -q -r requirements.txt 2>nul

REM Run the application
python NSE_Option_Chain_Analyzer.py

pause
