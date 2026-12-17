@echo off
title House Price Prediction - Deep Regression Web App
cd /d "%~dp0"

echo =====================================================================
echo    PROJECT 4: HOUSE PRICE PREDICTION WITH DEEP REGRESSION NETWORKS
echo =====================================================================
echo.

if exist ".venv\Scripts\python.exe" goto VENV_OK
echo [ERROR] Virtual environment (.venv) not found at:
echo %~dp0.venv
echo Please run: python -m venv .venv
pause
exit /b 1

:VENV_OK
echo [INFO] Activating virtual environment (.venv)...
call ".venv\Scripts\activate.bat"

echo [INFO] Starting Streamlit Web Application...
echo.
call ".venv\Scripts\streamlit.exe" run app.py --browser.gatherUsageStats false

pause
