FROM node:24-bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential ca-certificates jq python3 util-linux \
    && npm install -g --no-audit --no-fund \
        @musistudio/claude-code-router@3.1.6 @openai/codex@0.174.0 \
    && npm cache clean --force \
    && apt-get purge -y --auto-remove build-essential python3 \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --uid 10001 --user-group --home-dir /data/ccr \
        --no-create-home --shell /usr/sbin/nologin ccr

COPY run.sh /usr/local/bin/start-ccr
RUN chmod 0755 /usr/local/bin/start-ccr

CMD ["/usr/local/bin/start-ccr"]
