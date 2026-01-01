# Entorno de Desarrollo React - 2ºDAW

Este proyecto contiene un entorno dockerizado listo para usar. Funciona igual en Windows, Linux y Mac.

## Requisitos Previos (Solo una vez)
Asegúrate de tener Docker instalado. Si estás en Ubuntu, asegúrate de haber añadido tu usuario al grupo docker para no tener que usar 'sudo' constantemente:
`sudo usermod -aG docker $USER` (requiere cerrar sesión y volver a entrar).

## Instrucciones de Inicio Rápido

1. **Descomprimir / Clonar:**
   Descarga este proyecto y entra en la carpeta desde la terminal.

2. **Primer Arranque e Instalación:**
   Ejecuta el siguiente comando. Esto descargará Node, construirá el contenedor e instalará las dependencias automáticamente (tardará unos minutos la primera vez):

   docker compose up

3. **Programar:**
   - Abre tu navegador en: http://localhost:5173
   - Abre la carpeta del proyecto en VS Code.
   - Edita `src/App.jsx` y verás los cambios al instante.

## Preguntas Frecuentes

**¿Cómo instalo una librería nueva (ej. react-router-dom)?**
No uses `npm install` en tu terminal normal. Abre una nueva terminal y lanza:
docker compose exec app npm install react-router-dom

**¿Me sale error de permisos al guardar archivos?**
Si Linux te dice "Access Denied" al intentar guardar un archivo, ejecuta esto en la terminal dentro de la carpeta del proyecto para reclamar la propiedad de los archivos:
sudo chown -R $USER .

**¿Cómo apago el servidor?**
Pulsa `Ctrl + C` en la terminal o escribe:
docker compose down
