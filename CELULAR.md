# Usar God's Eye View en iPhone y Android

La app corre en tu computadora Windows. Tailscale (gratis, uso personal) conecta tu celular con la PC desde cualquier lugar, con HTTPS. Solo tus dispositivos pueden entrar.

## Preparar la computadora (una vez)

1. Instala Node.js 24 LTS desde https://nodejs.org.
2. Instala Tailscale desde https://tailscale.com/download. Crea tu cuenta e inicia sesión.
3. En https://login.tailscale.com/admin/dns activa **HTTPS Certificates**.
4. Descarga este repositorio: botón verde **Code** > **Download ZIP**. Descomprime el ZIP.
5. Abre la carpeta. Haz doble clic en `abrir-en-celular.bat`.
6. Si Tailscale muestra un enlace para habilitar Serve o HTTPS, ábrelo y acepta.
7. Espera el recuadro con la dirección `https://....ts.net`. Anota esa dirección.
8. Llaves API (opcional): en la PC abre `http://localhost:4173` > **POWER UP**.

## Preparar el celular (una vez)

1. Instala la app Tailscale (App Store o Play Store).
2. Inicia sesión con la misma cuenta. Enciende la conexión.
3. Abre la dirección `https://....ts.net` (Safari en iPhone, Chrome en Android).
4. iPhone: toca **Compartir** > **Agregar a pantalla de inicio**.
5. Android: toca **⋮** > **Agregar a la pantalla principal**.

## Uso diario

1. En la PC: doble clic en `abrir-en-celular.bat`.
2. En el celular: Tailscale encendido. Toca el ícono.

## Límites

- La PC debe estar encendida, con la ventana negra abierta.
- Si la PC se suspende, la app no abre. Configura Windows para que no se suspenda.
- Provider Settings (POWER UP) solo funciona en la PC, no en el celular.
