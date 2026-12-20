@echo off
rem Starts God's Eye View for phones on the same Wi-Fi. Double-click to run.
cd /d "%~dp0"
where node >nul 2>nul || (
  echo Falta Node.js. Instala la version 24 LTS desde https://nodejs.org y vuelve a abrir este archivo.
  pause
  exit /b 1
)
if not exist node_modules (
  echo Primera vez: instalando, espera unos minutos...
  call npm ci || (pause & exit /b 1)
)
echo.
echo ============================================================
echo  En tu celular, con el mismo Wi-Fi, abre la direccion
echo  que aparece abajo en la linea "Network:"
echo  Ejemplo: http://192.168.1.50:4173
echo  No cierres esta ventana mientras uses la app.
echo ============================================================
echo.
set HOST=0.0.0.0
set PORT=4173
call npm run dev
pause
