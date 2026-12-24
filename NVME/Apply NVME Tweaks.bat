@echo off
setlocal EnableExtensions DisableDelayedExpansion
title NVMe driver values
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo NVMe driver values
echo.
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "QueueDepth" REG_DWORD 0x40
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "NvmeMaxReadSplit" REG_DWORD 0x4
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "NvmeMaxWriteSplit" REG_DWORD 0x4
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "ForceFlush" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "ImmediateData" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "MaxSegmentsPerCommand" REG_DWORD 0x100
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "MaxOutstandingCmds" REG_DWORD 0x100
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "ForceEagerWrites" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "MaxQueuedCommands" REG_DWORD 0x100
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "MaxOutstandingIORequests" REG_DWORD 0x100
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "NumberOfRequests" REG_DWORD 0x5dc
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "IoSubmissionQueueCount" REG_DWORD 0x3
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "IoQueueDepth" REG_DWORD 0x40
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "HostMemoryBufferBytes" REG_DWORD 0x5dc
call :set "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "ArbitrationBurst" REG_DWORD 0x100
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "QueueDepth" REG_DWORD 0x40
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "NvmeMaxReadSplit" REG_DWORD 0x4
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "NvmeMaxWriteSplit" REG_DWORD 0x4
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "ForceFlush" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "ImmediateData" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "MaxSegmentsPerCommand" REG_DWORD 0x100
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "MaxOutstandingCmds" REG_DWORD 0x100
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "ForceEagerWrites" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "MaxQueuedCommands" REG_DWORD 0x100
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "MaxOutstandingIORequests" REG_DWORD 0x100
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "NumberOfRequests" REG_DWORD 0x5dc
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "IoSubmissionQueueCount" REG_DWORD 0x3
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "IoQueueDepth" REG_DWORD 0x40
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "HostMemoryBufferBytes" REG_DWORD 0x5dc
call :set "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "ArbitrationBurst" REG_DWORD 0x100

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
