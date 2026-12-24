@echo off
setlocal EnableExtensions DisableDelayedExpansion
title General DirectX Tweaks, set 2
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo General DirectX Tweaks, set 2
echo.
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "CreateGdiPrimaryOnSlaveGPU" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DriverSupportsCddDwmInterop" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkCddSyncDxAccess" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkCddSyncGPUAccess" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkCddWaitForVerticalBlankEvent" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkCreateSwapChain" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkFreeGpuVirtualAddress" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkOpenSwapChain" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkShareSwapChainObject" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkWaitForVerticalBlankEvent" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "DxgkWaitForVerticalBlankEvent2" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "SwapChainBackBuffer" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl" "TdrResetFromTimeoutAsync" REG_DWORD 0x1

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
