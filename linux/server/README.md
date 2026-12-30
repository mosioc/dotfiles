# Ubuntu server configuration

Run these commands from the dotfiles root over an authorized administrative
session. Each subsection covers a separate policy. Review the destination and existing
overrides before installing a file. Save a private backup of each file you
replace and note which paths are new. Keep host-specific exceptions in private files. Use a second login to verify access
while the original session and recovery console are available.

## System journal

The [journal drop-in](systemd/journald.conf.d/80-logging.conf) makes the
storage and forwarding choices explicit. With automatic storage, creating
the persistent directory lets journald keep logs across boots. A local
syslog daemon can also receive messages. Review its own destinations first.

```sh
sudo systemd-analyze cat-config systemd/journald.conf
sudo install -d /etc/systemd/journald.conf.d
sudo install -m 0644 linux/server/systemd/journald.conf.d/80-logging.conf /etc/systemd/journald.conf.d/
sudo mkdir -p /var/log/journal
sudo systemd-tmpfiles --create --prefix /var/log/journal
sudo systemctl restart systemd-journald.service
sudo journalctl --flush
sudo systemd-analyze cat-config systemd/journald.conf
sudo journalctl --header | grep -q /var/log/journal/ && echo "Persistent journal detected"
sudo journalctl --disk-usage
sudo journalctl --list-boots
```

Check the current boot again after the next planned reboot. The profile uses
the distribution's journal size and age defaults. For a host with an explicit
disk budget, set `SystemMaxUse`, `SystemKeepFree` or `MaxRetentionSec` in a
separate private drop-in. Review both journal and syslog storage when both
are active. [journald.conf reference](https://manpages.ubuntu.com/manpages/resolute/en/man5/journald.conf.5.html)

## OpenSSH server

First test public-key access in a fresh connection with connection sharing
disabled. Confirm the intended account can perform maintenance and has a
recovery path. The [server policy](ssh/sshd_config.d/00-local-hardening.conf)
permits root login with keys, disables password and keyboard-interactive
authentication, and turns off X11 forwarding. Review interactive MFA
requirements first. The [SSH client example](../ssh_config.example) belongs
on the workstation.

Check the position of the Include directive and any Match rules. OpenSSH
usually takes the first value it reads for an option. Check the effective
policy for the actual account and connection with `sshd -T -C` if conditional
rules apply. On Ubuntu with the `ssh.service` unit, run each step separately.

```sh
sudo sshd -T | grep -E '^(permitrootlogin|pubkeyauthentication|passwordauthentication|kbdinteractiveauthentication|permitemptypasswords|x11forwarding) '
sudo install -d /etc/ssh/sshd_config.d
sudo install -m 0644 linux/server/ssh/sshd_config.d/00-local-hardening.conf /etc/ssh/sshd_config.d/
sudo sshd -t
sudo sshd -T | grep -E '^(permitrootlogin|pubkeyauthentication|passwordauthentication|kbdinteractiveauthentication|permitemptypasswords|x11forwarding) '
```

After validation succeeds and the effective policy matches the intended
access, run `sudo systemctl reload ssh.service`. Verify a new independent
connection before closing the original. [Ubuntu OpenSSH guide](https://documentation.ubuntu.com/server/how-to/security/openssh-server/)

## Fail2ban

The [base jail](fail2ban/jail.local) reads SSH failures from the system
journal. Five failed attempts within ten minutes trigger a one-hour ban.
The three defaults also apply to other jails that inherit them. Merge these
sections into an existing `jail.local` if it already contains local policies.
Set the actual SSH port privately if the service uses a custom port.

```sh
sudo apt-get install fail2ban python3-systemd
sudo install -m 0644 linux/server/fail2ban/jail.local /etc/fail2ban/jail.local
```

For escalating bans, also install the [repeat-ban override](fail2ban/jail.d/90-repeat-bans.local)
before validation. This variant scopes the factor of two and the 24-hour
ceiling to SSH. The base profile uses a fixed ban duration on a clean install.

```sh
sudo install -m 0644 linux/server/fail2ban/jail.d/90-repeat-bans.local /etc/fail2ban/jail.d/
```

Validate the merged settings. On success, enable the service and reload its
configuration. Check the active jail and confirm the three values are
3600 seconds, 600 seconds and 5 attempts respectively.

```sh
sudo fail2ban-client -t
sudo systemctl enable --now fail2ban
sudo fail2ban-client reload
sudo fail2ban-client status sshd
sudo fail2ban-client get sshd bantime
sudo fail2ban-client get sshd findtime
sudo fail2ban-client get sshd maxretry
sudo fail2ban-client get sshd journalmatch
sudo fail2ban-client get sshd bantime.increment
```

The last command checks whether the repeat-ban override is active.
Keep jail status and banned addresses private. Check the active firewall
backend and confirm the actions cover the service's listening ports.
[Fail2ban configuration reference](https://github.com/fail2ban/fail2ban/blob/master/config/jail.conf)

## Firewall defaults

Review `sudo ufw status verbose`, `sudo ufw show added` and `sudo ss -lnt`.
Allow the actual management connection and required services first. Verify
the rules for IPv4 and IPv6 and any upstream firewall. For a host with
ordinary inbound services and no forwarding requirement, the defaults are:

```sh
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw default deny routed
```

Apply each change separately. On a fresh host, review the allow rules before
running `sudo ufw enable`. Verify a second SSH connection and each required
service from outside. Review routed traffic and container port publishing
separately on hosts running containers or acting as gateways.

## Optional manual update policy

The [APT profile](apt/apt.conf.d/20auto-upgrades) refreshes package lists daily
and disables periodic installation of unattended upgrades. Use this only
when an operator owns a regular security patch schedule. Check the effective
settings before deciding whether to apply this override.

```sh
apt-config dump | grep '^APT::Periodic::'
sudo install -m 0644 linux/server/apt/apt.conf.d/20auto-upgrades /etc/apt/apt.conf.d/
apt-config dump | grep '^APT::Periodic::'
systemctl list-timers 'apt-daily*'
```

A running update service alone tells you little about which packages get
installed. Check the effective APT values after any package or image changes.
[Ubuntu automatic updates](https://documentation.ubuntu.com/server/how-to/software/automatic-updates/)

## Recovery

Restore each replaced file from its private backup. Remove only a drop-in
you added during this setup. Validate SSH and Fail2ban again before reloading
them. Restart journald after restoring its configuration and check disk usage.
Keep existing journal files for the retention policy to manage. Restore the
previous firewall rules and defaults from the recovery session if a probe
fails. Recheck the APT values and confirm the next update window.
