FROM alpine:latest
RUN apk add --no-cache wget tar

# Скачиваем релиз Chisel напрямую
RUN wget -O chisel.tar.gz https://github.com

# Распаковываем именно скачанный нами файл
RUN tar -xzf chisel.tar.gz

# Открываем порт 10000 для Render
EXPOSE 10000

# Запускаем сервер
CMD ["./chisel", "server", "--port", "10000", "--reverse"]
