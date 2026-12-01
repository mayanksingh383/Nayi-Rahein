@echo off
setlocal
cd /d "%~dp0"
if errorlevel 1 goto failed

where node >nul 2>nul
if errorlevel 1 (
    echo ERROR: Node.js is not installed or is not on PATH.
    echo Install Node.js, reopen this window, and run this file again.
    goto failed
)

where npm >nul 2>nul
if errorlevel 1 (
    echo ERROR: npm is not installed or is not on PATH.
    echo Reinstall Node.js with npm, reopen this window, and run this file again.
    goto failed
)

if not exist "package.json" (
    echo ERROR: package.json was not found. Keep this file in the project folder.
    goto failed
)

if not exist "server.js" (
    echo ERROR: server.js was not found. Keep this file in the project folder.
    goto failed
)

echo Checking server syntax...
node --check server.js
if errorlevel 1 goto failed

echo Installing project dependencies...
call npm install --no-audit --no-fund
if errorlevel 1 goto failed

set "PROJECT_PORT="
for /f "delims=" %%P in ('powershell -NoProfile -Command "$p=3000; while ($p -le 3010) { $listener=New-Object System.Net.Sockets.TcpListener([System.Net.IPAddress]::IPv6Any,$p); $listener.Server.DualMode=$true; try { $listener.Start(); $listener.Stop(); Write-Output $p; exit 0 } catch { $p++ } }; exit 1"') do set "PROJECT_PORT=%%P"
if not defined PROJECT_PORT (
    echo ERROR: No available port was found between 3000 and 3010.
    goto failed
)
set "PORT=%PROJECT_PORT%"
if not "%PORT%"=="3000" echo Port 3000 is busy; using port %PORT% instead.

echo Starting Nayi Rahein website...
echo Open http://localhost:%PORT%/frontend/html-files/01-index.html in your browser.
echo Press Ctrl+C to stop the server.
call npm start
if errorlevel 1 goto failed

echo The server has stopped.
pause
exit /b 0

:failed
echo.
echo Startup failed. Check the error above, then try again.
pause
exit /b 1
