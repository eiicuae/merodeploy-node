FROM node:24-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends curl ca-certificates && rm -rf /var/lib/apt/lists/* \
    && curl -fsSL https://github.com/SagerNet/sing-box/releases/download/v1.14.3/sing-box-1.14.3-linux-amd64.tar.gz -o /tmp/sb.tar.gz \
    && tar -xzf /tmp/sb.tar.gz -C /tmp \
    && mv /tmp/sing-box-1.14.3-linux-amd64/sing-box /usr/local/bin/sing-box \
    && chmod +x /usr/local/bin/sing-box \
    && rm -rf /tmp/sb.tar.gz /tmp/sing-box-1.14.3-linux-amd64 \
    && sing-box version \
    && curl -fsSL https://github.com/komari-monitor/komari-agent/releases/download/1.6.20/komari-agent-linux-amd64 -o /usr/local/bin/komari-agent \
    && chmod +x /usr/local/bin/komari-agent
COPY config.template.json start.sh ./
RUN chmod +x start.sh
ENV PORT=3000
EXPOSE 3000
CMD ["sh", "/app/start.sh"]
