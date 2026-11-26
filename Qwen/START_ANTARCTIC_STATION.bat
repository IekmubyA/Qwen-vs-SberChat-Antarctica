@echo off
setlocal EnableExtensions
title Qwen Antarctic Research Station Launcher
cd /d "%~dp0"
echo ============================================================
echo  QWEN - ANTARCTIC RESEARCH STATION
echo ============================================================
echo.
set "PYEXE="
where py.exe >nul 2>nul && set "PYEXE=py.exe"
if not defined PYEXE (where python.exe >nul 2>nul && set "PYEXE=python.exe")
if not defined PYEXE (
  echo [ERROR] Python was not found in PATH.
  pause
  exit /b 1
)
for /f %%P in ('powershell -NoProfile -Command "$l=[System.Net.Sockets.TcpListener]::new([Net.IPAddress]::Loopback,0);$l.Start();$p=($l.LocalEndpoint).Port;$l.Stop();$p"') do set "PORT=%%P"
if not defined PORT (
  echo [ERROR] Could not choose a free local port.
  pause
  exit /b 1
)
echo [1/3] Starting local HTTP server on 127.0.0.1:%PORT% ...
start "Antarctic Station HTTP Server" /min cmd /c ""%PYEXE%" -m http.server %PORT% --bind 127.0.0.1"
echo [2/3] Waiting for server ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$port=%PORT%; $ok=$false; for($i=0;$i -lt 40;$i++){ try { $c=New-Object Net.Sockets.TcpClient; $c.Connect('127.0.0.1',$port); $c.Close(); $ok=$true; break } catch { Start-Sleep -Milliseconds 250 } }; if(-not $ok){ exit 1 }"
if errorlevel 1 (
  echo [ERROR] HTTP server did not start.
  pause
  exit /b 1
)
echo [3/3] Opening scene in browser ...
start "" "http://127.0.0.1:%PORT%/antarctic_station.html"
echo.
echo Scene launched. You may close this launcher window.
timeout /t 4 /nobreak >nul
endlocal
exit /b 0
