@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Undo General DirectX Tweaks, set 2
:: Undo file. It removes or restores only the values that the apply file writes.
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo Undo General DirectX Tweaks, set 2
echo.
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "CreateGdiPrimaryOnSlaveGPU"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DriverSupportsCddDwmInterop"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkCddSyncDxAccess"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkCddSyncGPUAccess"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkCddWaitForVerticalBlankEvent"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkCreateSwapChain"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkFreeGpuVirtualAddress"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkOpenSwapChain"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkShareSwapChainObject"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkWaitForVerticalBlankEvent"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkWaitForVerticalBlankEvent2"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "SwapChainBackBuffer"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "TdrResetFromTimeoutAsync"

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
