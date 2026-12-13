FROM alpine:3 AS builder
RUN apk add --no-cache curl ca-certificates \
    && curl -fsSL https://github.com/SagerNet/sing-box/releases/download/v1.14.3/sing-box-1.14.3-linux-amd64-musl.tar.gz -o /tmp/sb.tar.gz \
    && tar -xzf /tmp/sb.tar.gz -C /tmp \
    && mv /tmp/sing-box-1.14.3-linux-amd64-musl/sing-box /usr/local/bin/sing-box \
    && chmod +x /usr/local/bin/sing-box \
    && /usr/local/bin/sing-box version \
    && curl -fsSL https://github.com/komari-monitor/komari-agent/releases/download/1.6.20/komari-agent-linux-amd64 -o /usr/local/bin/komari-agent \
    && chmod +x /usr/local/bin/komari-agent \
    && curl -fsSL https://github.com/cloudflare/cloudflared/releases/download/2025.10.1/cloudflared-linux-amd64 -o /usr/local/bin/cloudflared \
    && chmod +x /usr/local/bin/cloudflared \
    && /usr/local/bin/cloudflared --version

FROM alpine:3
WORKDIR /app
RUN apk upgrade --no-cache && apk add --no-cache ca-certificates
COPY --from=builder /usr/local/bin/sing-box /usr/local/bin/komari-agent /usr/local/bin/cloudflared /usr/local/bin/
COPY config.template.json start.sh ./
RUN chmod +x start.sh
ENV PORT=3000
EXPOSE 3000
CMD ["sh", "/app/start.sh"]
