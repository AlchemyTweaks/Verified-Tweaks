@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Undo Direct3D values, INTEL
:: Undo file. It removes or restores only the values that the apply file writes.
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo Undo Direct3D values, INTEL
echo.
call :del "HKCU\SOFTWARE\Microsoft\Direct3D" "DisableVidMemVBs"
call :del "HKCU\SOFTWARE\Microsoft\Direct3D" "MMX Fast Path"
call :del "HKCU\SOFTWARE\Microsoft\Direct3D" "FlipNoVsync"
call :del "HKLM\SOFTWARE\Microsoft\Direct3D\Drivers" "SoftwareOnly"
call :del "HKLM\SOFTWARE\Microsoft\DirectDraw" "EmulationOnly"
call :del "HKLM\SOFTWARE\WOW6432Node\Microsoft\Direct3D\Drivers" "SoftwareOnly"
call :del "HKLM\SOFTWARE\WOW6432Node\Microsoft\DirectDraw" "EmulationOnly"

echo.
echo RESULT: %GOOD% of %TOTAL% OK
if not "%GOOD%"=="%TOTAL%" goto :bad
if "%TOTAL%"=="0" goto :bad
echo Restart Windows for the change to load.
pause
exit /b 0

:bad
echo Something did not go through. Read the [FAIL] lines above.
pause
exit /b 1

:del
set /a TOTAL+=1
reg delete %1 /v %2 /f >nul 2>&1
reg query %1 /v %2 >nul 2>&1
if not errorlevel 1 goto :delbad
echo [OK]   %~2 removed
set /a GOOD+=1
goto :eof
:delbad
echo [FAIL] %~2 is still there
goto :eof
