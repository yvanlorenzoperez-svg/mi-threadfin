FROM alpine:latest

# Instalar dependencias
RUN apk add --no-cache wget ca-certificates tzdata

# Crear directorio
WORKDIR /app

# Descargar Threadfin
RUN wget -O threadfin https://github.com/Threadfin/Threadfin/releases/latest/download/threadfin-linux-amd64 \
    && chmod +x threadfin

# Puerto que usa Threadfin
EXPOSE 34400

# Volumen para configuración
VOLUME ["/app/config"]

# Ejecutar Threadfin
CMD ["./threadfin"]
