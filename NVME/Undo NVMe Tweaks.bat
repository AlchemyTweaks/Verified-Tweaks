@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Undo NVMe driver values
:: Undo file. It removes or restores only the values that the apply file writes.
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo Undo NVMe driver values
echo.
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "QueueDepth"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "NvmeMaxReadSplit"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "NvmeMaxWriteSplit"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "ForceFlush"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "ImmediateData"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "MaxSegmentsPerCommand"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "MaxOutstandingCmds"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "ForceEagerWrites"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "MaxQueuedCommands"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "MaxOutstandingIORequests"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "NumberOfRequests"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "IoSubmissionQueueCount"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "IoQueueDepth"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "HostMemoryBufferBytes"
call :del "HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters" "ArbitrationBurst"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "QueueDepth"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "NvmeMaxReadSplit"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "NvmeMaxWriteSplit"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "ForceFlush"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "ImmediateData"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "MaxSegmentsPerCommand"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "MaxOutstandingCmds"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "ForceEagerWrites"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "MaxQueuedCommands"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "MaxOutstandingIORequests"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "NumberOfRequests"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "IoSubmissionQueueCount"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "IoQueueDepth"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "HostMemoryBufferBytes"
call :del "HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device" "ArbitrationBurst"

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
