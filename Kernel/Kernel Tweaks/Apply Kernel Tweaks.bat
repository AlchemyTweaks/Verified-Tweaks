@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Kernel values
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo Kernel values
echo.
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "MaxDynamicTickDuration" REG_DWORD 0xa
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "MaximumSharedReadyQueueSize" REG_DWORD 0x80
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "BufferSize" REG_DWORD 0x20
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "IoQueueWorkItem" REG_DWORD 0x20
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "IoQueueWorkItemToNode" REG_DWORD 0x20
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "IoQueueWorkItemEx" REG_DWORD 0x20
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "IoQueueThreadIrp" REG_DWORD 0x20
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "ExTryQueueWorkItem" REG_DWORD 0x20
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "ExQueueWorkItem" REG_DWORD 0x20
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "IoEnqueueIrp" REG_DWORD 0x20
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "XMMIZeroingEnable" REG_DWORD 0x0
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "UseNormalStack" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "UseNewEaBuffering" REG_DWORD 0x1
call :set "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" "StackSubSystemStackSize" REG_DWORD 0x10000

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
