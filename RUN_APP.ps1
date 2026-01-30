# NSE Option Chain Analyzer - PowerShell Launcher
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "NSE Option Chain Analyzer - Launcher" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Python is installed
try {
    $pythonVersion = python --version 2>&1
    Write-Host "Python found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Python is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Python from https://www.python.org/downloads/" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Install dependencies
Write-Host ""
Write-Host "Checking dependencies..." -ForegroundColor Yellow
pip install -q -r requirements.txt 2>$null

# Run the application
Write-Host ""
Write-Host "Starting application..." -ForegroundColor Green
Write-Host ""
python NSE_Option_Chain_Analyzer.py

Read-Host "Press Enter to exit"
