<h1 align="center">Continuity</h1>

<p align="center">Wireless phone and laptop integration for Arch Linux with Hyprland and an Android phone, built from existing free tools.</p>

---

[Quick start](#quick-start) · [What it does](#what-it-does) · [Project layout](#project-layout)

---

Continuity connects your Android phone and your laptop over your local
network only — no cloud accounts, no rooting or flashing the phone. It is a
set of small shell scripts and ready-made configs that combine KDE Connect
(for notifications, clipboard, SMS, and control), LocalSend (for file
transfer), and scrcpy (for mirroring and controlling the phone screen). It is
made for someone running Arch Linux with the Hyprland window manager.

## Quick start

Check your system, install the needed packages, apply the configs and
helper commands, then run the health check:

```bash
./install/00-preflight.sh
./install/10-packages.sh --yes
./install/30-apply-config.sh --apply
~/.local/bin/ck-doctor
```

`00-preflight.sh` only reports what it finds. `10-packages.sh --yes` installs
the missing Arch packages (it prompts for sudo). `30-apply-config.sh` is a
dry run by default; with `--apply` it backs up the files it changes, symlinks
the `ck-*` commands into `~/.local/bin/`, and adds the Hyprland and Waybar
config from `configs/`. `ck-doctor` exits 0 when the setup is healthy.

Gotcha: the firewall helper (`install/20-firewall.sh`) needs port values in a
local, git-ignored `.local-reference/ports.env` file that is not in this
repo, and the phone still needs the KDE Connect and LocalSend apps set up —
see [docs/RUNBOOK.md](docs/RUNBOOK.md) and
[android/CHECKLIST.md](android/CHECKLIST.md).

## What it does

Three parts, all over your local network:

| Plane | Tool | What it is for |
|---|---|---|
| Control | KDE Connect | Notifications, clipboard, SMS, media, ring and lock |
| Data | LocalSend | Sending files and messages both ways |
| Pixel | scrcpy | Mirroring and controlling the phone screen over ADB |

Commands installed into `~/.local/bin/`: `ck-menu` (launcher menu),
`ck-status` (what is connected), `ck-doctor` (health check), `ck-send`
(send a file to the phone), and `ck-mirror` (mirror the screen, USB first,
otherwise Wi-Fi). Files sent to the laptop land in `~/continuity`.

More detail: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) explains the
design, [docs/SECURITY.md](docs/SECURITY.md) covers the safety choices, and
[docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) covers problems.
Uninstall/restore is handled by `install/90-uninstall.sh` and
`./install/30-apply-config.sh --restore`.

## Project layout

```
Continuity/
├── bin/         # ck-* commands (doctor, menu, mirror, send, status)
├── install/     # numbered setup scripts, preflight to uninstall
├── configs/     # Hyprland, Waybar, KDE Connect, and firewall configs
├── docs/        # runbook, architecture, security, and test notes
├── android/     # phone setup checklist
└── tests/       # smoke test for the scripts
```
