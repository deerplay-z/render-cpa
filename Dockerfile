FROM alpine:latest

# 下载 CLIProxyAPI
RUN apk add --no-cache wget tar ca-certificates \
    && wget -q https://github.com/router-for-me/CLIProxyAPI/releases/download/v6.9.0/CLIProxyAPI_6.9.0_linux_amd64.tar.gz \
    && tar xzf CLIProxyAPI_6.9.0_linux_amd64.tar.gz \
    && mv cli-proxy-api /usr/local/bin/ \
    && chmod +x /usr/local/bin/cli-proxy-api \
    && rm -rf CLIProxyAPI_6.9.0_linux_amd64.tar.gz

COPY config.yaml /app/config.yaml

EXPOSE 8317

CMD ["cli-proxy-api", "-config", "/app/config.yaml"]
