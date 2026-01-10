FROM fyb3roptik/threadfin:latest

FROM alpine:latest

WORKDIR /app

COPY threadfin /app/threadfin
RUN chmod +x /app/threadfin

EXPOSE 10000

CMD sh -c "./threadfin -host 0.0.0.0 -port ${PORT}"
