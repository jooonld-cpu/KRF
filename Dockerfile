FROM alpine:latest
RUN apk add --no-cache wget tar

# Скачиваем официальный стабильный релиз Chisel v1.10.1 для Linux
RUN wget https://github.com

# Распаковываем архив
RUN tar -xzf chisel_1.10.1_linux_amd64.tar.gz

# Открываем порт 10000 для Render
EXPOSE 10000

# Запускаем сервер
CMD ["./chisel", "server", "--port", "10000", "--reverse"]
