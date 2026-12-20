# Usar God's Eye View en iPhone y Android

La app corre en tu computadora Windows. El celular la abre por Wi-Fi.

## Preparar la computadora (una vez)

1. Instala Node.js 24 LTS desde https://nodejs.org.
2. Descarga este repositorio: botón verde **Code** > **Download ZIP**. Descomprime el ZIP.
3. Abre la carpeta. Haz doble clic en `abrir-en-celular.bat`.
4. Si Windows pregunta por el firewall, permite el acceso en **Redes privadas**.
5. Espera la línea `Network: http://...:4173`. Anota esa dirección.

## Abrir en el celular

1. Conecta el celular al mismo Wi-Fi que la computadora.
2. Abre la dirección anotada (Safari en iPhone, Chrome en Android).
3. iPhone: toca **Compartir** > **Agregar a pantalla de inicio**.
4. Android: toca **⋮** > **Agregar a la pantalla principal**.
5. Desde ahora, abre la app con el ícono.

## Límites

- La computadora debe estar encendida, con la ventana negra abierta.
- Fuera de tu Wi-Fi no abre.
- El micrófono (voz) no funciona por esta vía: el celular exige HTTPS. Usa el chat escrito.
- Si la dirección cambia (el router asigna otra), vuelve a anotarla y crea el ícono otra vez.
- Cualquier persona en tu Wi-Fi puede abrir la app y usar tus llaves API. Usa esto solo en tu red de casa.
