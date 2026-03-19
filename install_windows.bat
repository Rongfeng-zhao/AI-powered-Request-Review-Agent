@echo off
setlocal
chcp 65001 >nul
cd /d %~dp0

if not exist backend (
  echo [ERROR] backend folder not found.
  pause
  exit /b 1
)

echo [INFO] Checking Python...
set "PY_CMD="
py -3 --version >nul 2>nul
if not errorlevel 1 set "PY_CMD=py -3"
if not defined PY_CMD (
  python --version >nul 2>nul
  if not errorlevel 1 set "PY_CMD=python"
)
if not defined PY_CMD (
  echo [ERROR] Python 3.10+ not found.
  echo [HINT] Install Python from python.org and enable "Add Python to PATH".
  pause
  exit /b 1
)

if exist backend\.venv\Scripts\python.exe (
  call backend\.venv\Scripts\python.exe --version >nul 2>nul
  if errorlevel 1 (
    echo [WARN] Existing virtual environment is broken. Recreating...
    rmdir /s /q backend\.venv
  )
)

if not exist backend\.venv\Scripts\python.exe (
  echo [INFO] Creating virtual environment...
  call %PY_CMD% -m venv backend\.venv
  if errorlevel 1 (
    echo [ERROR] Failed to create venv.
    pause
    exit /b 1
  )
)

echo [INFO] Installing dependencies...
call backend\.venv\Scripts\python.exe -m pip install --upgrade pip
if errorlevel 1 (
  echo [ERROR] Failed to upgrade pip.
  pause
  exit /b 1
)

call backend\.venv\Scripts\python.exe -m pip install -r backend\requirements.txt
if errorlevel 1 (
  echo [ERROR] Failed to install dependencies.
  pause
  exit /b 1
)

echo [DONE] Environment is ready.
echo [NEXT] Double-click start_windows.bat to launch service.
pause
exit /b 0
