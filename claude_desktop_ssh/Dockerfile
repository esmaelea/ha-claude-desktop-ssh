FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates curl git jq openssh-server procps ripgrep \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --uid 10001 --user-group --home-dir /data/claude \
        --no-create-home --shell /bin/bash claude \
    && passwd -d claude \
    && rm -f /etc/ssh/ssh_host_*_key /etc/ssh/ssh_host_*_key.pub

COPY sshd_config /etc/ssh/claude_sshd_config
COPY run.sh /usr/local/bin/start-claude-ssh
RUN chmod 0755 /usr/local/bin/start-claude-ssh

CMD ["/usr/local/bin/start-claude-ssh"]
