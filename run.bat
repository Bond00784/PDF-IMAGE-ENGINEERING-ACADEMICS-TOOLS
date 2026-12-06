@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title PrAnay Tools - Local Server

echo ======================================================
echo                PrAnay Tools - Launcher
echo ======================================================
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js is missing. Install Node.js 22 LTS first.
  goto :failed
)
if not exist package.json (
  echo [ERROR] package.json is missing. Extract the complete project ZIP first.
  goto :failed
)
if not exist "node_modules\.bin\vite.cmd" (
  echo [ERROR] Dependencies are not installed or installation was incomplete.
  echo Run install.bat first. If it fails, run diagnose.bat and share diagnostics.txt.
  goto :failed
)
if not exist "node_modules\react\package.json" (
  echo [ERROR] React dependency is missing. Run install.bat again.
  goto :failed
)

echo Starting the local development server...
echo Keep this window open while using PrAnay Tools.
echo Open: http://localhost:5173
echo.
call npm run dev -- --host 127.0.0.1 --strictPort
if errorlevel 1 (
  echo.
  echo [ERROR] The local server stopped with an error.
  echo Run diagnose.bat and share diagnostics.txt if you need help.
  goto :failed
)
echo.
echo The local server has stopped.
echo.
pause
exit /b 0

:failed
echo.
echo PrAnay Tools could not start. Review the error above.
echo.
pause
exit /b 1
