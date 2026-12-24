@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Extra kernel worker threads
:: Made by PRDGY_Ace
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo Extra kernel worker threads
echo.
set "EXE=HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Executive"
set /a N=%NUMBER_OF_PROCESSORS%
call :num "AdditionalCriticalWorkerThreads"
call :num "AdditionalDelayedWorkerThreads"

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

:num
set /a TOTAL+=1
set "GOTN=-1"
reg add "%EXE%" /v %1 /t REG_DWORD /d %N% /f >nul 2>&1
for /f "tokens=3" %%a in ('reg query "%EXE%" /v %1 2^>nul') do set /a GOTN=%%a
if not "%GOTN%"=="%N%" goto :numbad
echo [OK]   %~1 = %N%
set /a GOOD+=1
goto :eof
:numbad
echo [FAIL] %~1 was not written
goto :eof
