# Claude Desktop SSH for Home Assistant OS

This local Home Assistant app runs an SSH and SFTP server for the Code tab in Claude Desktop. It uses a regular Linux account named `claude` with a persistent home at `/data/claude`. The app has no Home Assistant configuration, media, or backup mounts. Claude Desktop installs Claude Code into the SSH environment when it connects. Model requests still use your Claude account.

The repository also contains [Claude Code Router](claude_code_router/DOCS.md), a separate app for routing model requests and signing into Codex on your server.

## Install the app

1. In Home Assistant, open **Settings → Apps → Install app**. In the three-dot menu, choose **Repositories** and add `https://github.com/esmaelea/ha-claude-desktop-ssh`.
2. Select **Claude Desktop SSH** in the new repository section and click **Install**.
3. In PowerShell, create a dedicated SSH key. If the file already exists, reuse it or pick a new name.
   ```powershell
   New-Item -ItemType Directory -Force "$env:USERPROFILE\.ssh" | Out-Null
   ssh-keygen -t ed25519 -f "$env:USERPROFILE\.ssh\ha_claude"
   Get-Content "$env:USERPROFILE\.ssh\ha_claude.pub"
   ```
4. Copy the public key line starting with `ssh-ed25519` into the app's **Configuration → ssh_public_key**. Save and start the app. The default port is `2222`. If that port is already in use, choose a free port in the app's **Network** configuration. Keep the SSH port on your LAN.
5. In the app’s **Log** tab, find the `SHA256:` host key fingerprint. Test the connection from PowerShell. Use your Home Assistant IP address if `homeassistant.local` does not resolve.
   ```powershell
   ssh -p 2222 -i "$env:USERPROFILE\.ssh\ha_claude" claude@homeassistant.local "id -un; pwd"
   sftp -P 2222 -i "$env:USERPROFILE\.ssh\ha_claude" claude@homeassistant.local
   ```
   On the first connection, accept the SSH host key only if its fingerprint matches the app log. The first command should print `claude` and `/data/claude`. The second should open an `sftp>` prompt. Type `exit` to close it.

## Connect Claude Desktop

Open **Code → New environment → SSH → Add SSH connection**. Set the host to `claude@homeassistant.local`, port to `2222`, and SSH key to the private key file named `ha_claude` on your PC. Choose `/data/claude` as your initial remote folder, or choose a project folder you already cloned inside it. The repo and coding commands run on the Home Assistant machine. For private Git repos, set up your Git authentication inside the SSH workspace.

Turn on **Start on boot** from the app info page once the connection works. If you want to stop using the workspace, stop the app. Store any work you want to keep in Git or back it up before uninstalling.

This workspace uses Claude Desktop's normal Claude sign-in. It does not add subscription switching.

- [Claude Desktop SSH sessions](https://code.claude.com/docs/en/desktop#ssh-sessions)
- [Install a local Home Assistant app](https://contributors.home-assistant.io/apps/first-app/)
