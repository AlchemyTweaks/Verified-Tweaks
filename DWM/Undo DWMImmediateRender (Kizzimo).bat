@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Undo DWM values, Kizzimo set
:: Undo file. It removes or restores only the values that the apply file writes.
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo Undo DWM values, Kizzimo set
echo.
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "UseHWDrawListEntriesOnWARP"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "ResampleModeOverride"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "RenderThreadWatchdogTimeoutMilliseconds"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "ParallelModePolicy"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableResizeOptimization"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableMegaRects"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableFrontBufferRenderChecks"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableEffectCaching"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableDesktopOverlays"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnablePrimitiveReordering"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "MaxD3DFeatureLevel"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "OverlayQualifyCount"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "OverlayDisqualifyCount"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "ResizeTimeoutModern"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "ResizeTimeoutGdi"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "HighColor"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "DisableDeviceBitmaps"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableCpuClipping"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "DisableDrawListCaching"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "AnimationsShiftKey"
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "AnimationAttributionEnabled" REG_DWORD 0x1
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableCommonSuperSets"
call :del "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "DisableAdvancedDirectFlip"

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

:set
set /a TOTAL+=1
reg add %1 /v %2 /t %3 /d %4 /f >nul 2>&1
set "GOT="
for /f "tokens=*" %%a in ('reg query %1 /v %2 2^>nul') do set "GOT=%%a"
if /i not "%GOT%"=="%~2    %~3    %~4" goto :setbad
echo [OK]   %~2 = %~4
set /a GOOD+=1
goto :eof
:setbad
echo [FAIL] %~2 was not written
goto :eof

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
