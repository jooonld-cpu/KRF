FROM alpine:latest

# Скачиваем chisel напрямую из официальных репозиториев Alpine Linux
RUN apk add --no-cache chisel

# Открываем порт 10000 для Render
EXPOSE 10000

# Запускаем сервер
CMD ["chisel", "server", "--port", "10000", "--reverse"]

