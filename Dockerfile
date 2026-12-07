FROM alpine:3.21

COPY internal /tmp/internal

RUN rm -rf /tmp/internal \
    && apk add --no-cache ca-certificates curl \
    && ARCH=$(uname -m) \
    && if [ "$ARCH" = "x86_64" ]; then FSB_ARCH="amd64"; else FSB_ARCH="arm64"; fi \
    && curl -fSL "https://github.com/WikioApps/TG-FileStreamBot-GoLang/releases/download/latest/fsb-linux-${FSB_ARCH}" \
       -o /usr/local/bin/fsb \
    && chmod +x /usr/local/bin/fsb \
    && apk del curl

WORKDIR /tmp
EXPOSE 8080
CMD ["/usr/local/bin/fsb", "run"]
