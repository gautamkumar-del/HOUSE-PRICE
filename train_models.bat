@echo off
title House Price Prediction - Training & Experiments Suite
cd /d "%~dp0"

echo =====================================================================
echo    PROJECT 4: TRAINING & BENCHMARKING DEEP REGRESSION NETWORKS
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

echo [INFO] Running data preparation and deep neural network experiments...
call ".venv\Scripts\python.exe" -m src.train_experiments

echo.
echo [INFO] Regenerating Jupyter Notebook...
call ".venv\Scripts\python.exe" src/create_notebook.py

echo.
echo =====================================================================
echo [SUCCESS] All models trained and saved to models/
echo [SUCCESS] Figures generated in reports/figures/
echo [SUCCESS] Notebook updated: house_price_regression_deep_dive.ipynb
echo =====================================================================
pause
