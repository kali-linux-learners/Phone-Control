@echo off
setlocal EnableDelayedExpansion
title Phone Control
REM ============================================================
REM  phone-control.bat - control your Android phone from Windows
REM  Double-click to run. Uses scrcpy (free, open source).
REM ============================================================

set "SCRCPY_DIR="
call :findscrcpy
if not defined SCRCPY_DIR (
  echo.
  echo  Installing scrcpy ^(this only happens once^)...
  winget install --id Genymobile.scrcpy -e --accept-source-agreements --accept-package-agreements
  call :findscrcpy
)
if not defined SCRCPY_DIR (
  echo.
  echo  Downloading scrcpy directly from GitHub...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $r=Invoke-RestMethod 'https://api.github.com/repos/Genymobile/scrcpy/releases/latest'; $a=$r.assets | Where-Object { $_.name -like '*win64*.zip' } | Select-Object -First 1; $z=Join-Path $env:TEMP 'scrcpy.zip'; Invoke-WebRequest $a.browser_download_url -OutFile $z; Expand-Archive $z (Join-Path $env:LOCALAPPDATA 'scrcpy') -Force"
  call :findscrcpy
)
if not defined SCRCPY_DIR (
  echo.
  echo  [!] Couldn't install scrcpy. Check your internet connection and try again.
  pause
  exit /b 1
)
set "PATH=!SCRCPY_DIR!;%PATH%"
echo  Using scrcpy from !SCRCPY_DIR!

:menu
cls
echo.
echo   ==========  PHONE CONTROL  ==========
echo.
echo    1. Connect with USB cable
echo    2. Switch to Wi-Fi  (plug in by USB first, then unplug)
echo    3. Reconnect over Wi-Fi  (already set up before)
echo    4. Control + record screen to a video
echo    5. Wi-Fi with NO cable  (Android 11+ "Wireless debugging")
echo    6. Quit
echo.
echo   Shortcuts in the phone window:
echo     Click/drag = tap/swipe     Right-click = Back
echo     Alt+H = Home   Alt+S = Recent apps   Alt+P = Power
echo     Alt+N = Notifications   Ctrl+V = paste PC text to phone
echo     Drag a file onto the window = copy it to the phone
echo     Drag an .apk onto the window = install it
echo.
set "choice="
set /p choice="  Pick 1-6: "

if "%choice%"=="1" goto usb
if "%choice%"=="2" goto wifi
if "%choice%"=="3" goto reconnect
if "%choice%"=="4" goto record
if "%choice%"=="5" goto pair
if "%choice%"=="6" exit /b 0
goto menu

:waitdevice
echo.
echo  Waiting for phone... unlock it and tap "Allow USB debugging" if asked.
adb start-server >nul 2>nul
for /l %%i in (1,1,30) do (
  adb devices | findstr /e /c:"device" >nul && goto :eof
  timeout /t 2 /nobreak >nul
)
echo.
echo  [!] No phone found. Check:
echo      - USB debugging is ON (Settings ^> Developer options)
echo      - the cable supports data, not just charging
echo      - you tapped Allow on the phone
pause
goto menu

:usb
call :waitdevice
call :run
goto menu

:wifi
call :waitdevice
set "ip="
set "line="
adb shell ip route > "%TEMP%\phone-route.txt" 2>nul
for /f "tokens=*" %%L in ('findstr /c:"src" "%TEMP%\phone-route.txt"') do if not defined line set "line=%%L"
for /f "tokens=*" %%L in ('findstr /c:"wlan" "%TEMP%\phone-route.txt"') do set "line=%%L"
set "grab="
for %%w in (!line!) do (
  if defined grab if not defined ip set "ip=%%w"
  if "%%w"=="src" set "grab=1"
)
if "!ip!"=="" (
  echo.
  echo  [!] Couldn't find the phone's Wi-Fi address.
  echo      Make sure Wi-Fi is ON on the phone, or use option 5 instead.
  pause
  goto menu
)
echo  Phone Wi-Fi address: !ip!
adb tcpip 5555
timeout /t 4 /nobreak >nul
call :tryconnect !ip!:5555 || goto menu
echo !ip!:5555> "%USERPROFILE%\.phone-control-addr"
echo.
echo  Connected over Wi-Fi - you can unplug the USB cable now.
timeout /t 3 /nobreak >nul
call :run -s !ip!:5555
goto menu

:reconnect
set "addr="
if exist "%USERPROFILE%\.phone-control-addr" set /p addr=<"%USERPROFILE%\.phone-control-addr"
if not "!addr!"=="" echo  Last address: !addr!   ^(just press Enter to use it^)
set "newaddr="
set /p newaddr="  Phone address (IP:port): "
if not "!newaddr!"=="" set "addr=!newaddr!"
if "!addr!"=="" goto menu
call :tryconnect !addr! || goto menu
echo !addr!> "%USERPROFILE%\.phone-control-addr"
call :run -s !addr!
goto menu

:pair
echo.
echo  On the phone (same Wi-Fi as this PC):
echo    Settings ^> Developer options ^> Wireless debugging ^> turn ON
echo    then tap "Pair device with pairing code".
echo.
set "pairaddr="
set "paircode="
set /p pairaddr="  IP address & port shown in the PAIRING popup: "
set /p paircode="  6-digit pairing code: "
adb pair !pairaddr! !paircode!
echo.
echo  Now look at the main Wireless debugging screen (NOT the popup).
set "addr="
set /p addr="  IP address & Port shown there: "
call :tryconnect !addr! || goto menu
echo !addr!> "%USERPROFILE%\.phone-control-addr"
call :run -s !addr!
goto menu

:tryconnect
adb connect %1 > "%TEMP%\phone-connect.txt" 2>&1
type "%TEMP%\phone-connect.txt"
findstr /c:"connected to" "%TEMP%\phone-connect.txt" >nul
if not errorlevel 1 exit /b 0
echo.
echo  [!] Couldn't connect over Wi-Fi. Common fixes:
echo      - Phone and PC must be on the SAME Wi-Fi (not guest Wi-Fi, mobile data or VPN)
echo      - If the phone restarted, redo option 2 with the cable, or use option 5
echo      - On option 5 the port changes every time - use the new one from the phone
echo      - Allow "adb" through Windows Firewall if Windows asks
pause
exit /b 1

:record
call :waitdevice
for /f %%t in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd-HHmmss"') do set "stamp=%%t"
set "out=%USERPROFILE%\Videos\phone-!stamp!.mp4"
echo  Recording to !out!  (close the phone window to stop)
call :run --record "!out!"
echo  Saved: !out!
pause
goto menu

:run
scrcpy --stay-awake --turn-screen-off --max-size 1600 --video-bit-rate 8M --window-title "My Phone" %*
goto :eof

:findscrcpy
for /f "delims=" %%p in ('where scrcpy 2^>nul') do if not defined SCRCPY_DIR set "SCRCPY_DIR=%%~dpp"
if defined SCRCPY_DIR goto :eof
for /f "delims=" %%p in ('dir /s /b "%LOCALAPPDATA%\Microsoft\WinGet\Links\scrcpy.exe" "%LOCALAPPDATA%\Microsoft\WinGet\Packages\scrcpy.exe" 2^>nul') do if not defined SCRCPY_DIR set "SCRCPY_DIR=%%~dpp"
if defined SCRCPY_DIR goto :eof
for /f "delims=" %%p in ('dir /s /b "%USERPROFILE%\scoop\apps\scrcpy\scrcpy.exe" "%LOCALAPPDATA%\scrcpy\scrcpy.exe" 2^>nul') do if not defined SCRCPY_DIR set "SCRCPY_DIR=%%~dpp"
goto :eof
