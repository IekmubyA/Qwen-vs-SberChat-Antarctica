@echo off
setlocal EnableExtensions
title SberChat Antarctic Station Launcher

cd /d "%~dp0"

echo ============================================================
echo  SBERCHAT - ANTARCTIC RESEARCH STATION
echo ============================================================
echo.
echo Folder:
echo   %CD%
echo.

set "PYEXE="
where py.exe >nul 2>nul && set "PYEXE=py.exe"
if not defined PYEXE (
    where python.exe >nul 2>nul && set "PYEXE=python.exe"
)

if not defined PYEXE (
    echo [ERROR] Python was not found in PATH.
    echo.
    echo Python is required only to run a tiny local HTTP server.
    echo Make sure py.exe or python.exe is available.
    echo.
    pause
    exit /b 1
)

echo [OK] Python launcher: %PYEXE%
echo.

for /f %%P in ('powershell -NoProfile -Command "$l=[System.Net.Sockets.TcpListener]::new([Net.IPAddress]::Loopback,0);$l.Start();$p=($l.LocalEndpoint).Port;$l.Stop();$p"') do set "PORT=%%P"

if not defined PORT (
    echo [ERROR] Could not select a free local port.
    pause
    exit /b 1
)

echo [1/3] Starting local HTTP server on 127.0.0.1:%PORT% ...

start "SberChat Antarctic HTTP Server" /min cmd /c ""%PYEXE%" -m http.server %PORT% --bind 127.0.0.1"

echo [2/3] Waiting for server ...

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$port=%PORT%; $ok=$false; for($i=0;$i -lt 40;$i++){ try { $c=New-Object Net.Sockets.TcpClient; $c.Connect('127.0.0.1',$port); $c.Close(); $ok=$true; break } catch { Start-Sleep -Milliseconds 250 } }; if(-not $ok){ exit 1 }"

if errorlevel 1 (
    echo.
    echo [ERROR] HTTP server did not start.
    echo.
    pause
    exit /b 1
)

echo [3/3] Opening SberChat scene in browser ...
echo.
echo URL:
echo   http://127.0.0.1:%PORT%/sberchat_antarctic_station.html
echo.

start "" "http://127.0.0.1:%PORT%/sberchat_antarctic_station.html"

echo ============================================================
echo  Scene launched.
echo.
echo  This launcher may now be closed.
echo  A minimized local HTTP server remains running for the scene.
echo ============================================================
echo.
timeout /t 4 /nobreak >nul
endlocal
exit /b 0
