@echo off
setlocal EnableExtensions DisableDelayedExpansion
title DWM values, Kizzimo set
:: Set collected by Kizzimo
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo DWM values, Kizzimo set
echo.
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "UseHWDrawListEntriesOnWARP" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "ResampleModeOverride" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "RenderThreadWatchdogTimeoutMilliseconds" REG_DWORD 0x0
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "ParallelModePolicy" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableResizeOptimization" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableMegaRects" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableFrontBufferRenderChecks" REG_DWORD 0x0
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableEffectCaching" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableDesktopOverlays" REG_DWORD 0x0
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnablePrimitiveReordering" REG_DWORD 0x0
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "MaxD3DFeatureLevel" REG_DWORD 0x0
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "OverlayQualifyCount" REG_DWORD 0x0
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "OverlayDisqualifyCount" REG_DWORD 0x0
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "ResizeTimeoutModern" REG_DWORD 0x0
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "ResizeTimeoutGdi" REG_DWORD 0x0
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "HighColor" REG_DWORD 0x0
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "DisableDeviceBitmaps" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableCpuClipping" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "DisableDrawListCaching" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "AnimationsShiftKey" REG_DWORD 0x0
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "AnimationAttributionEnabled" REG_DWORD 0x0
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "EnableCommonSuperSets" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\WINDOWS\DWM" "DisableAdvancedDirectFlip" REG_DWORD 0x1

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
