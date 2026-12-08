# Claude Code Router on Home Assistant OS

This app runs Claude Code Router and the Codex CLI on your Home Assistant server. Router settings and Codex credentials are stored in its private app data. The Claude Desktop SSH app gives your coding session its separate workspace.

## Install and sign in

1. Refresh the Home Assistant app store, select **Claude Code Router** from this repository, and install it.
2. In the app's **Configuration**, set **management_token** to a random string of at least 32 characters. For example, run `[guid]::NewGuid().ToString("N")` in PowerShell. Turn on **codex_device_login** and save.
3. Enable device-code sign-in in your ChatGPT account security settings. Start the Home Assistant app, open its **Log** tab, and use the OpenAI sign-in page and one-time code shown there. The router starts after sign-in succeeds. The code and management token should stay private.
4. Browse to `http://homeassistant.local:3458/?ccr_web_token=YOUR_MANAGEMENT_TOKEN`, using the Home Assistant LAN IP if the hostname does not resolve and the host port shown in the app's **Network** tab if changed.
5. Under **Providers → Add Provider**, import **Codex API** from the detected local agent login. Choose a GPT model and use **Check Connection** to verify that the account can run it.
6. In **API Keys**, create a separate CCR client key. Under **Server**, set **Host** to `0.0.0.0`, keep the internal port `3456`, and restart the gateway. Clients use your Home Assistant address and the host port mapped to `3456/tcp`.

The management endpoint and the model gateway are separate. The example addresses are for your home LAN. Keep both off internet port forwarding. Use a trusted HTTPS reverse proxy if you need to access the gateway across an untrusted network.

## Connect an SSH coding session

Configure Claude Desktop's third-party **Gateway** with the model gateway address and the CCR client key. In the third-party inference settings, allowlist only the SSH host that runs Claude Code, and choose the exact model name exposed by CCR. The SSH environment and the desktop client must both be able to reach the gateway. Claude Desktop may need an explicit model entry for models it does not automatically show.

- [Claude Desktop gateway setup](https://claude.com/docs/third-party/claude-desktop/gateway)
- [Claude Desktop third-party SSH sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions)
- [CCR Codex provider import](https://ccrdesk.top/en/configuration/providers/#codex)
- [Codex device-code login](https://learn.chatgpt.com/docs/auth?surface=cli#login-on-headless-devices)
