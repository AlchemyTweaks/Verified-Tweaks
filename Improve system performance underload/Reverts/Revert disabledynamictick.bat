@echo off
setlocal EnableExtensions DisableDelayedExpansion
title disabledynamictick back to default
:: Removes the boot option instead of writing "no", so nothing is left behind.
set /a TOTAL=0
set /a GOOD=0

reg query "HKU\S-1-5-19" >nul 2>&1
if errorlevel 1 (
  echo [FAIL] Right-click this file and choose Run as administrator. Nothing was changed.
  pause
  exit /b 1
)

echo disabledynamictick back to default
echo.
set /a TOTAL=1
bcdedit /deletevalue {current} disabledynamictick >nul 2>&1
bcdedit /enum {current} | findstr /i /c:"disabledynamictick" >nul
if errorlevel 1 goto :gone
echo disabledynamictick is in the boot settings now:
bcdedit /enum {current} | findstr /i /c:"disabledynamictick"
echo [FAIL] The option is still there.
goto :end
:gone
echo disabledynamictick is not in the boot settings, so Windows uses its default.
set /a GOOD+=1
:end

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
