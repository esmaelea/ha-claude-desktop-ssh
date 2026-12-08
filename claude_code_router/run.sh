#!/bin/sh
set -eu

export HOME=/data/ccr
install -d -m 0700 -o ccr -g ccr "$HOME"

if ! CCR_WEB_AUTH_TOKEN="$(jq -er '
    .management_token | select(type == "string" and test("^[A-Za-z0-9_-]{32,}$"))
' /data/options.json)"; then
    printf '%s\n' 'Set management_token to at least 32 letters, numbers, underscores or hyphens in the app configuration.' >&2
    exit 1
fi
export CCR_WEB_AUTH_TOKEN

run_as_ccr() {
    setpriv --reuid=ccr --regid=ccr --init-groups -- "$@"
}

if jq -e '.codex_device_login == true' /data/options.json >/dev/null &&
    ! run_as_ccr test -f "$HOME/.codex/auth.json"; then
    printf '%s\n' 'Complete Codex device sign-in using the URL and one-time code below.'
    run_as_ccr codex login --device-auth
fi

cd "$HOME"
exec setpriv --reuid=ccr --regid=ccr --init-groups -- \
    ccr serve --host 0.0.0.0 --port 3458 --no-open
