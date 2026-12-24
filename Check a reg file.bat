@echo off
title Check a .reg file
if "%~1"=="" (
  echo Drag a .reg file from this repo and drop it on this file.
  echo It only reads the registry. It changes nothing.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Check-RegFile.ps1" "%~1"
set "RC=%ERRORLEVEL%"
pause
exit /b %RC%
