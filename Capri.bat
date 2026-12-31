@echo off
rem Capri 2.5 launcher — double-click to run her.
cd /d "%~dp0"
where python >nul 2>nul
if errorlevel 1 (
  echo Python was not found on PATH.
  echo Install Python 3.11+ from https://www.python.org/downloads/
  echo tick "Add python.exe to PATH", then double-click Capri.bat again.
  pause
  exit /b 1
)
echo Capri 2.5
python -m capri run %*
if errorlevel 1 (
  echo.
  echo Capri stopped with an error. Try:  python -m capri doctor
  pause
)
