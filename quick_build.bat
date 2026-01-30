@echo off
echo Installing PyInstaller...
pip install pyinstaller

echo.
echo Building executable...
pyinstaller NSE_OCA.spec

echo.
echo Done! Check dist folder for NSE_Option_Chain_Analyzer.exe
pause
