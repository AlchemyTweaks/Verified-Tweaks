@echo off
setlocal EnableExtensions DisableDelayedExpansion
title NVIDIA dynamic P-state off
:: Finds every NVIDIA adapter by driver provider. No fixed adapter number.
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo NVIDIA dynamic P-state off
echo.
set "CLS=HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}"
for %%i in (0000 0001 0002 0003 0004 0005 0006 0007 0008 0009) do call :gpu %%i
if "%TOTAL%"=="0" echo [FAIL] No NVIDIA graphics card found. Nothing was changed.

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

:gpu
reg query "%CLS%\%1" /v ProviderName 2>nul | findstr /i /c:"NVIDIA" >nul
if errorlevel 1 goto :eof
echo NVIDIA adapter found at %1
call :set "%CLS%\%1" "DisableDynamicPstate" REG_DWORD 0x1
goto :eof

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
