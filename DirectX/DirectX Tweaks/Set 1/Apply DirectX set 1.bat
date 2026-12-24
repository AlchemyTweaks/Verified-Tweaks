@echo off
setlocal EnableExtensions DisableDelayedExpansion
title General DirectX Tweaks, set 1
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo General DirectX Tweaks, set 1
echo.
call :set "HKLM\SOFTWARE\Microsoft\DirectX" "DXGI_PREEMPTION_MODE" REG_DWORD 0x3
call :set "HKLM\SOFTWARE\Microsoft\DirectX" "DXGI_FRAME_LATENCY_WAITABLE_OBJECT" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\DirectX" "DXGI_SWAP_CHAIN_WAITABLE_OBJECT" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\DirectX" "DXGI_FORCE_FLIP_DISCARD" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\DirectX" "DXGI_SWAP_CHAIN_SCALE" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\DirectX" "DXGI_SWAP_CHAIN_ALLOW_MODE_SWITCH" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\DirectX" "DXGI_SWAP_CHAIN_FULLSCREEN_FLIP_MODE" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\DirectX" "DXGI_DISABLE_DWM_THROTTLING" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\DirectX" "DXGI_FORCE_FLIP_SEQUENTIAL" REG_DWORD 0x1
call :set "HKLM\SOFTWARE\Microsoft\DirectX" "DXGI_FORCE_FULLSCREEN_FLIP_MODE" REG_DWORD 0x3
call :set "HKLM\SOFTWARE\Microsoft\DirectX" "DXGI_MAX_FRAME_LATENCY" REG_DWORD 0x2
call :set "HKLM\SOFTWARE\Microsoft\DirectX" "DXGI_USE_OPTIMIZED_SWAP_CHAIN" REG_DWORD 0x1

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
