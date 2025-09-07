@echo off
setlocal enabledelayedexpansion
REM Usage: scripts\dev.cmd [PORT]
set PORT=%1
if "%PORT%"=="" set PORT=8888

echo [dev] Ensuring virtual environment...
if not exist .venv (
  where py >nul 2>&1 && ( py -3 -m venv .venv ) || ( python -m venv .venv )
)

set VENV_PY=.venv\Scripts\python.exe
if not exist "%VENV_PY%" (
  echo [dev] Virtualenv missing. Aborting.
  exit /b 1
)

echo [dev] Upgrading pip...
"%VENV_PY%" -m pip install --upgrade pip

if exist requirements.txt (
  echo [dev] Installing requirements...
  "%VENV_PY%" -m pip install -r requirements.txt
)
if exist requirements-dev.txt (
  echo [dev] Installing dev requirements...
  "%VENV_PY%" -m pip install -r requirements-dev.txt
)

if not exist notebooks mkdir notebooks

echo [dev] Launching JupyterLab on port %PORT% ...
"%VENV_PY%" -m jupyter lab --port %PORT% --notebook-dir notebooks
