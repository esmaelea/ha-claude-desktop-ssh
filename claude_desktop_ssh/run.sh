#!/bin/sh
set -eu

if ! public_key="$(jq -er '
    .ssh_public_key
    | select(type == "string")
    | select(test("[\\r\\n]") | not)
    | select(test("^ssh-ed25519 [A-Za-z0-9+/]+={0,2}( .*)?$"))
' /data/options.json)"; then
    printf '%s\n' 'Set ssh_public_key to one ssh-ed25519 public key in the app configuration.' >&2
    exit 1
fi

install -d -m 0755 /run/sshd /etc/ssh/claude_authorized_keys
printf '%s\n' "$public_key" > /etc/ssh/claude_authorized_keys/claude
chmod 0644 /etc/ssh/claude_authorized_keys/claude
if ! ssh-keygen -l -f /etc/ssh/claude_authorized_keys/claude >/dev/null; then
    printf '%s\n' 'The SSH public key is invalid. Copy the full line from your .pub file.' >&2
    exit 1
fi

install -d -m 0700 /data/ssh
install -d -m 0700 -o claude -g claude /data/claude
if [ ! -f /data/ssh/ssh_host_ed25519_key ]; then
    ssh-keygen -q -t ed25519 -N '' -f /data/ssh/ssh_host_ed25519_key
fi

/usr/sbin/sshd -t -f /etc/ssh/claude_sshd_config
printf '%s\n' 'SSH host key fingerprint (compare with your SSH client):'
ssh-keygen -l -E sha256 -f /data/ssh/ssh_host_ed25519_key.pub
printf '%s\n' 'SSH and SFTP are ready for the claude user.'
exec /usr/sbin/sshd -D -e -f /etc/ssh/claude_sshd_config
