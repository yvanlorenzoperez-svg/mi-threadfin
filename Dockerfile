FROM alpine:latest

RUN apk add --no-cache wget ca-certificates tzdata

WORKDIR /app

# Descargar Threadfin (versión válida)
RUN wget -O threadfin https://github.com/Threadfin/Threadfin/releases/download/1.2.37/threadfin_1.2.37_linux_amd64 \
    && chmod +x threadfin

EXPOSE 34400

VOLUME ["/app/config"]

CMD ["./threadfin"]
