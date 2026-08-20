FROM alpine:latest
RUN apk add --no-cache curl

# Ссылка зашифрована в Base64, чтобы буфер обмена не мог её обрезать
RUN ADDR=$(echo "aHR0cHM6Ly9naXRodWIuY29tL2pwaWxsb3JhL2NoaXNlbC9yZWxlYXNlcy9kb3dubG9hZC92MS4xMC4xL2NoaXNlbF8xLjEwLjFfbGludXhfYW1kNjQudGFyLmd6" | base64 -d) && \
    curl -L -o chisel.tar.gz "$ADDR" && \
    tar -xzf chisel.tar.gz && \
    mv chisel /usr/local/bin/chisel && \
    chmod +x /usr/local/bin/chisel && \
    rm -f chisel.tar.gz

EXPOSE 10000
CMD ["chisel", "server", "--port", "10000", "--reverse"]
