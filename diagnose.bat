@echo off
setlocal EnableExtensions
cd /d "%~dp0"
set "LOG=%~dp0diagnostics.txt"
(
  echo PrAnay Tools Diagnostics
  echo Date: %DATE% %TIME%
  echo Project folder: %CD%
  echo.
  echo [Node]
  where node
  node --version
  echo.
  echo [npm]
  where npm
  npm --version
  echo Registry:
  npm config get registry
  echo.
  echo [Project]
  if exist package.json (echo package.json: found) else (echo package.json: MISSING)
  if exist package-lock.json (echo package-lock.json: found) else (echo package-lock.json: not present; npm install will be used)
  if exist node_modules\.bin\vite.cmd (echo Vite: installed) else (echo Vite: MISSING)
  if exist node_modules\react\package.json (echo React: installed) else (echo React: MISSING)
  echo.
  echo [npm registry test]
  npm ping
  echo.
  echo [Last install log, if present]
  if exist install.log (powershell -NoProfile -Command "Get-Content install.log -Tail 80") else (echo install.log not found)
) > "%LOG%" 2>&1

echo Diagnostics saved to:
echo %LOG%
echo.
type "%LOG%"
echo.
pause
