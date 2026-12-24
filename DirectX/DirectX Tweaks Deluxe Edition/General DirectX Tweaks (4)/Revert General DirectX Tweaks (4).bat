@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Undo General DirectX Tweaks, set 4
:: Undo file. It removes or restores only the values that the apply file writes.
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo Undo General DirectX Tweaks, set 4
echo.
call :del "HKLM\SOFTWARE\Microsoft\Direct3D\Drivers" "ForceRgbRasterizer"
call :del "HKLM\SOFTWARE\Microsoft\Direct3D\Drivers" "EnumReference"
call :del "HKLM\SOFTWARE\Microsoft\Direct3D\Drivers" "EnumSeparateMMX"
call :del "HKLM\SOFTWARE\Microsoft\Direct3D\Drivers" "EnumRamp"
call :del "HKLM\SOFTWARE\Microsoft\Direct3D\Drivers" "EnumNullDevice"
call :del "HKLM\SOFTWARE\Microsoft\Direct3D\Drivers" "UseMMXForRGB"
call :del "HKLM\SOFTWARE\Wow6432Node\Microsoft\Direct3D\Drivers" "ForceRgbRasterizer"
call :del "HKLM\SOFTWARE\Wow6432Node\Microsoft\Direct3D\Drivers" "EnumReference"
call :del "HKLM\SOFTWARE\Wow6432Node\Microsoft\Direct3D\Drivers" "EnumSeparateMMX"
call :del "HKLM\SOFTWARE\Wow6432Node\Microsoft\Direct3D\Drivers" "EnumRamp"
call :del "HKLM\SOFTWARE\Wow6432Node\Microsoft\Direct3D\Drivers" "EnumNullDevice"
call :del "HKLM\SOFTWARE\Wow6432Node\Microsoft\Direct3D\Drivers" "UseMMXForRGB"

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
