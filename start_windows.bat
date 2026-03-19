@echo off
setlocal
chcp 65001 >nul
cd /d %~dp0

if not exist logs mkdir logs
set "LOG_FILE=%~dp0logs\backend_start.log"
echo ==== %date% %time% start_windows ==== > "%LOG_FILE%"

if not exist backend (
  echo [ERROR] backend folder not found.
  echo [ERROR] backend folder not found.>> "%LOG_FILE%"
  pause
  exit /b 1
)

if not exist backend\.venv\Scripts\python.exe (
  echo [ERROR] Virtual env not found.
  echo [HINT] Please run install_windows.bat first.
  echo [ERROR] Virtual env not found.>> "%LOG_FILE%"
  pause
  exit /b 1
)

call backend\.venv\Scripts\python.exe --version >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Virtual env is broken after migration.
  echo [HINT] Please run install_windows.bat to recreate the environment.
  echo [ERROR] Virtual env is broken after migration.>> "%LOG_FILE%"
  pause
  exit /b 1
)

echo [INFO] Checking available port (8000/8010/8080/8899)...
echo [INFO] Checking available port (8000/8010/8080/8899)...>> "%LOG_FILE%"
set "PORT="
for %%P in (8000 8010 8080 8899) do (
  netstat -ano | findstr /R /C:":%%P .*LISTENING" >nul
  if errorlevel 1 (
    set "PORT=%%P"
    goto :port_ready
  )
)

echo [ERROR] No available port found in 8000/8010/8080/8899.
echo [HINT] Close occupied services, then try again.
echo [ERROR] No available port found.>> "%LOG_FILE%"
pause
exit /b 1

:port_ready
echo [INFO] Starting backend server on http://127.0.0.1:%PORT% ...
echo [INFO] Starting backend server on http://127.0.0.1:%PORT% ...>> "%LOG_FILE%"
start "NanshaAI Backend" cmd /k "cd /d %~dp0backend && .venv\Scripts\python.exe -m uvicorn app.main:app --host 127.0.0.1 --port %PORT% 1>> ..\logs\backend_start.log 2>&1"

set "READY=0"
for /l %%I in (1,1,10) do (
  timeout /t 1 >nul
  netstat -ano | findstr /R /C:":%PORT% .*LISTENING" >nul
  if not errorlevel 1 (
    set "READY=1"
    goto :server_ready
  )
)

echo [ERROR] Backend did not start successfully.
echo [HINT] Check logs\backend_start.log and the "NanshaAI Backend" window.
echo [ERROR] Backend did not start successfully.>> "%LOG_FILE%"
pause
exit /b 1

:server_ready
start "" http://127.0.0.1:%PORT%
echo [DONE] Browser opened. Close the backend window to stop service.
echo [DONE] Browser opened on http://127.0.0.1:%PORT%>> "%LOG_FILE%"
exit /b 0
