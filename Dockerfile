FROM alpine:latest
RUN apk add --no-cache curl

# Скачиваем напрямую уже распакованный файл Chisel для Linux
RUN curl -L -o /usr/local/bin/chisel https://github.com && \
    chmod +x /usr/local/bin/chisel

# Открываем порт 10000 для Render
EXPOSE 10000

# Запускаем сервер
CMD ["chisel", "server", "--port", "10000", "--reverse"]
