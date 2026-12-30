# First login on a Linux server

Use this baseline when setting up an account. Keep the server inventory,
connection commands and recovery details in a private location.

## Prepare the SSH client

On your own workstation, merge the [SSH example](ssh_config.example) into
`~/.ssh/config`. Replace the alias, host, user and key path privately. Put the
specific host block before broad defaults. The client selects the configured
key, adds it to a running agent on use and sends keepalives after 60 seconds
of inactivity. It disconnects after three unanswered probes. Check the
effective options locally with `ssh -G` followed by your chosen alias.

## Server configuration files

Use the [Ubuntu server configuration](server/README.md) for the SSH daemon,
Fail2ban, journal persistence, firewall defaults and the optional manual
update policy. Apply these once during provisioning or a deliberate change.
The shell profile runs at interactive startup.

## Check access and system health

1. Confirm the host key fingerprint through a trusted channel. Check that
   the recovery console works and keep your current session open during
   access changes.
2. Confirm the intended account and check storage, time synchronization
   and service health. Keep command output local.

   ```sh
   id
   cat /etc/os-release
   df -h /
   date -u
   ```

   On systemd hosts, run `timedatectl status` and `systemctl --failed`.
   Use `journalctl -u UNIT` with the affected unit name to investigate a failure.
3. Review security updates using the distribution's package manager. On
   Ubuntu, select the tools you need from the [package list](../ubuntu/packages.txt).
4. Verify key-based SSH access with a second, independent connection before
   tightening authentication. Check the effective SSH configuration, validate
   edits with `sshd -t` and confirm a fresh login after any reload. Keep the
   recovery session open until that succeeds.
5. Check active listeners with `ss -lnt` against the host's intended services.
   Keep administrative interfaces private and use a tunnel when needed.
   Grant monitoring accounts only the access required to inspect health and logs.
6. Check free space, backup freshness and alert delivery. Record changes,
   verification and recovery steps in the host's private maintenance log.

## Load the shell preferences

The [server profile](server.sh) adds the user bin directory to the search
path and selects Neovim when available. It works with Bash and Zsh. Review
the file and try it in an interactive shell from the dotfiles checkout.

```sh
. ./linux/server.sh
command -v nvim
```

To load it on each interactive login, copy the profile to your account.

```sh
mkdir -p "$HOME/.config/shell"
cp -i linux/server.sh "$HOME/.config/shell/server.sh"
```

Add this line once to the startup file your shell reads. For Bash, check
that the login profile sources `~/.bashrc`. For the shared Zsh setup use
`~/.zshrc.local` when you want the server profile.

```sh
[ ! -r "$HOME/.config/shell/server.sh" ] || . "$HOME/.config/shell/server.sh"
```

Open a second interactive session and verify the editor and command lookup.
To undo the setup, remove the line you added and open a new shell.
