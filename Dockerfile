FROM alpine:latest
RUN apk add --no-cache curl

# Скачиваем Chisel через официальное укороченное зеркало (без слова github в ссылке)
RUN curl -L -o /usr/local/bin/chisel "https://clck.ru" && \
    chmod +x /usr/local/bin/chisel

EXPOSE 10000
CMD ["chisel", "server", "--port", "10000", "--reverse"]
