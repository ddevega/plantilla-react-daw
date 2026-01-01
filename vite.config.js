import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [react()],
  server: {
    host: true,       // <--- ESTO ES LO IMPORTANTE (Permite acceso desde fuera del contenedor)
    strictPort: true, // Si el puerto 5173 está ocupado, falla en vez de cambiarlo
    port: 5173,       // El puerto que expusimos en Docker
    watch: {
      usePolling: true, // Necesario para que funcione el Hot Reload en Windows
    }
  }
})
