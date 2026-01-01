# Usamos una versión ligera de Node
FROM node:20-alpine

# Instalar dependencias necesarias para algunos sistemas (opcional pero recomendado)
RUN apk add --no-cache xdg-utils

# Crear directorio de trabajo y asignar dueño al usuario 'node'
# Esto evita problemas de "Access Denied" en el Ubuntu de tus alumnos
RUN mkdir -p /app && chown -R node:node /app

WORKDIR /app

# Copiamos archivos de dependencias con los permisos correctos
COPY --chown=node:node package*.json ./

# Cambiamos al usuario 'node'
USER node

# Instalamos las dependencias
RUN npm install

# Copiamos el código fuente
COPY --chown=node:node . .

# Exponemos el puerto de Vite
EXPOSE 5173

# Iniciamos el servidor
CMD ["npm", "run", "dev", "--", "--host"]