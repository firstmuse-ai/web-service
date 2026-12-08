# syntax=docker/dockerfile:1

# Stage 1: take the prebuilt core binary from the upstream image.
FROM ghcr.io/xtls/xray-core:latest AS core

# Stage 2: minimal runtime.
FROM alpine:3.20

RUN apk add --no-cache ca-certificates tzdata \
 && adduser -D -H appuser

COPY --from=core /usr/local/bin/ /usr/local/bin/
COPY config.json.template /app/config.json.template
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh \
 && mkdir -p /app \
 && chown -R appuser:appuser /app

USER appuser
WORKDIR /app

ENV PORT=8080

ENTRYPOINT ["/app/entrypoint.sh"]
