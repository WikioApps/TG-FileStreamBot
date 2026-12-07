FROM alpine:3.21

RUN apk add --no-cache ca-certificates curl tar \
    && ARCH=$(uname -m) \
    && if [ "$ARCH" = "x86_64" ]; then FSB_ARCH="amd64"; else FSB_ARCH="arm64"; fi \
    && curl -fSL "https://github.com/EverythingSuckz/TG-FileStreamBot/releases/download/v3.2.0/TG-FileStreamBot-v3.2.0-linux-${FSB_ARCH}.tar.gz" \
       | tar -xz -C /usr/local/bin \
    && chmod +x /usr/local/bin/fsb \
    && apk del curl tar

WORKDIR /tmp
EXPOSE 8080
CMD ["/usr/local/bin/fsb", "run"]
