FROM alpine:latest
RUN apk add --no-cache wget tar

# Скачиваем стабильный Chisel v1.10.1 для Linux
RUN wget https://github.com
RUN tar -xzf chisel_1.10.1_linux_amd64.tar.gz

# Прописываем порт 10000 (внутренний порт по умолчанию на Render)
EXPOSE 10000

# Запускаем Chisel в режиме сервера
CMD ["./chisel", "server", "--port", "10000", "--reverse"]
