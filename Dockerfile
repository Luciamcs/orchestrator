# Misma imagen base que acquire: Node 22
FROM node:22-slim

# Directorio de trabajo dentro del contenedor
WORKDIR /usr/src/app

# Copiamos primero los manifiestos para cachear dependencias
COPY package*.json ./

# Instalamos dependencias de producción
RUN npm ci --omit=dev

# Copiamos el resto del código
COPY . .

# El servicio del orquestador escucha en 8080
EXPOSE 8080

# Comando de arranque
CMD ["node", "server.js"]
