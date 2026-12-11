FROM ghcr.io/basicmachines-co/basic-memory:1.1.0@sha256:b443bf253ee68208dbd32ad0bff2878dea4827d564010c5cc4dd167a4c98e528

LABEL org.opencontainers.image.title="personal-knowledge" \
      org.opencontainers.image.description="Basic Memory MCP server bundled with personal-knowledge backup, verify, and restore scripts" \
      org.opencontainers.image.source="https://github.com/fuji44/personal-knowledge" \
      org.opencontainers.image.licenses="AGPL-3.0-only"

COPY --chmod=0755 scripts/backup.sh scripts/restore.sh scripts/verify-backup.sh /usr/local/bin/

USER root
RUN mkdir -p /data && chown appuser:appgroup /data
USER appuser

ENV HOME=/data \
    BASIC_MEMORY_HOME=/data

EXPOSE 8000
VOLUME ["/data"]

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD ["python3", "-c", "import socket; socket.create_connection(('127.0.0.1', 8000), 3).close()"]

CMD ["basic-memory", "mcp", "--transport", "streamable-http", "--host", "0.0.0.0", "--port", "8000"]
