@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title PrAnay Tools - Reliable Installer

set "LOG=%~dp0install.log"
set "NODE_MAJOR="
set "NODE_MINOR="
set "NODE_PATCH="

echo ======================================================
echo          PrAnay Tools - Dependency Installer
echo ======================================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js is not installed or is not available in PATH.
  echo Install Node.js 22 LTS from https://nodejs.org/
  goto :failed_no_log
)
where npm >nul 2>nul
if errorlevel 1 (
  echo [ERROR] npm was not found. Reinstall Node.js 22 LTS.
  goto :failed_no_log
)

for /f "tokens=1-3 delims=." %%a in ('node -p "process.versions.node"') do (
  set "NODE_MAJOR=%%a"
  set "NODE_MINOR=%%b"
  set "NODE_PATCH=%%c"
)
if not defined NODE_MAJOR (
  echo [ERROR] Could not read the Node.js version.
  goto :failed_no_log
)

set /a NODE_MAJOR_NUM=%NODE_MAJOR% 2>nul
set /a NODE_MINOR_NUM=%NODE_MINOR% 2>nul
set /a NODE_PATCH_NUM=%NODE_PATCH% 2>nul
if %NODE_MAJOR_NUM% LSS 20 (
  echo [ERROR] Node.js 20.19 or newer is required. Node.js 22 LTS is recommended.
  node --version
  goto :failed_no_log
)
if %NODE_MAJOR_NUM% EQU 20 if %NODE_MINOR_NUM% LSS 19 (
  echo [ERROR] Node.js 20.19 or newer is required. Your version is too old for Vite 7.
  node --version
  goto :failed_no_log
)
if %NODE_MAJOR_NUM% EQU 22 if %NODE_MINOR_NUM% LSS 12 (
  echo [ERROR] Node.js 22.12 or newer is required. Update Node.js 22 LTS.
  node --version
  goto :failed_no_log
)
if %NODE_MAJOR_NUM% GTR 22 (
  echo [WARNING] You are using a newer Node.js major version. Node.js 22 LTS is recommended.
)

if not exist package.json (
  echo [ERROR] package.json is missing. Extract the complete project ZIP first.
  goto :failed_no_log
)

echo Node.js: & node --version
echo npm:     & npm --version
echo.
echo Checking npm registry connectivity...
call npm ping
if errorlevel 1 (
  echo.
  echo [ERROR] npm cannot reach its package registry.
  echo Check internet access, VPN, proxy, firewall, or corporate network restrictions.
  echo Registry currently configured:
  call npm config get registry
  goto :failed_no_log
)

echo.
echo Installing dependencies. This needs internet access on the first run.
echo The complete output is being saved to install.log.
echo Please keep this window open.
echo.
> "%LOG%" echo PrAnay Tools installation log
>> "%LOG%" echo Date: %DATE% %TIME%
>> "%LOG%" echo Node: %NODE_MAJOR%.%NODE_MINOR%.%NODE_PATCH%
>> "%LOG%" echo.

if exist package-lock.json (
  call npm ci --no-audit --no-fund --fetch-retries=3 --fetch-timeout=120000 >> "%LOG%" 2>&1
) else (
  call npm install --no-audit --no-fund --fetch-retries=3 --fetch-timeout=120000 >> "%LOG%" 2>&1
)
if errorlevel 1 goto :install_failed

if not exist "node_modules\.bin\vite.cmd" (
  echo [ERROR] npm completed but Vite is missing.
  goto :install_failed
)
if not exist "node_modules\react\package.json" (
  echo [ERROR] npm completed but React is missing.
  goto :install_failed
)

echo.
echo [SUCCESS] Dependencies installed successfully.
echo You can now double-click run.bat.
echo Installation log: "%LOG%"
echo.
pause
exit /b 0

:install_failed
echo.
echo [ERROR] Dependency installation failed. The npm output is in install.log.
echo.
echo ---------------- LAST INSTALL LOG LINES ----------------
powershell -NoProfile -ExecutionPolicy Bypass -Command "if (Test-Path '%LOG%') { Get-Content '%LOG%' -Tail 45 }"
echo ----------------------------------------------------------
echo.
echo Common causes: no internet, blocked npm registry, proxy/VPN, or insufficient disk space.
echo Do not delete your source files. Fix the cause and run install.bat again.
echo Full log: "%LOG%"
echo.
pause
exit /b 1

:failed_no_log
echo.
echo Installation stopped before npm was run. Correct the error above and retry.
echo.
pause
exit /b 1
