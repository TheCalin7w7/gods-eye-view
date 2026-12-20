@echo off
rem Starts God's Eye View on this PC and shares it to your own devices over Tailscale (HTTPS). Double-click to run.
cd /d "%~dp0"
where node >nul 2>nul || (
  echo Falta Node.js. Instala la version 24 LTS desde https://nodejs.org y vuelve a abrir este archivo.
  pause
  exit /b 1
)
where tailscale >nul 2>nul || (
  echo Falta Tailscale. Instalalo desde https://tailscale.com/download, inicia sesion y vuelve a abrir este archivo.
  pause
  exit /b 1
)
if not exist node_modules (
  echo Primera vez: instalando, espera unos minutos...
  call npm ci || (pause & exit /b 1)
)
tailscale status --json > "%TEMP%\gev-ts.json" 2>nul
node -p "JSON.parse(require('fs').readFileSync(process.argv[1],'utf8')).Self.DNSName.replace(/\.$/,'')" "%TEMP%\gev-ts.json" > "%TEMP%\gev-ts.txt" 2>nul
set "TSHOST="
set /p TSHOST=<"%TEMP%\gev-ts.txt"
if not defined TSHOST (
  echo Tailscale no tiene sesion iniciada. Abre Tailscale, inicia sesion y vuelve a abrir este archivo.
  pause
  exit /b 1
)
rem Publishes https://<this PC>.ts.net to your own Tailscale devices only (not the internet). Stays on after restarts.
tailscale serve --bg 4173
echo.
echo ============================================================
echo  En tu celular (con Tailscale encendido) abre:
echo     https://%TSHOST%
echo  Llaves API: ponlas en ESTA PC en http://localhost:4173
echo  No cierres esta ventana mientras uses la app.
echo ============================================================
echo.
rem Only Tailscale Serve (on this PC) may forward requests; nothing else on the network reaches the server.
set HOST=127.0.0.1
set PORT=4173
set GEV_ALLOWED_HOSTS=%TSHOST%
set GEV_TRUSTED_PROXY_IPS=127.0.0.1
call npm run dev
pause
