@echo off
setlocal
cd /d "%~dp0"
title cocan-ultra-dashboard

where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo [cocan-ultra-dashboard] Node.js 18+ is required.
  echo Install it from https://nodejs.org/ and run this file again.
  echo.
  pause
  exit /b 1
)

node -e "process.exit(Number(process.versions.node.split('.')[0]) >= 18 ? 0 : 1)" >nul 2>nul
if errorlevel 1 (
  echo.
  echo [cocan-ultra-dashboard] Node.js 18+ is required; found an older version.
  echo Install it from https://nodejs.org/ and run this file again.
  echo.
  pause
  exit /b 1
)

echo [cocan-ultra-dashboard] local:  http://127.0.0.1:8787
echo [cocan-ultra-dashboard] LAN:    add --lan
echo [cocan-ultra-dashboard] press Ctrl+C to stop
echo.

node server.mjs %*
set "CODE=%ERRORLEVEL%"

if not "%CODE%"=="0" (
  echo.
  echo [cocan-ultra-dashboard] server exited with code %CODE%.
  echo Node.js 18+ is required: https://nodejs.org/
  echo.
  pause
)

exit /b %CODE%
