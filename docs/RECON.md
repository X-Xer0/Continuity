# RECON — 2026-10-14 (Phase 00, live outputs)

## Kernel / OS
- `uname -r` → `REDACTED-VERSION`
- `/etc/os-release` → `Arch Linux`, `ID=arch`
- Interpretation: current Arch, recent kernel.

## Session / compositor
- `XDG_SESSION_TYPE=wayland`, `XDG_CURRENT_DESKTOP=Hyprland`
- `hyprctl version` → Hyprland REDACTED-VERSION (Aug 2026 build)
- Portals: `xdg-desktop-portal-hyprland` active, `xdg-desktop-portal` active
- `hyprctl configerrors` → empty (clean)
- `hyprctl binds | SUPER+SHIFT+P` → free (keybind available)

## Packages present
- hyprland REDACTED-VERSION, xdg-desktop-portal-hyprland REDACTED-VERSION → OK
- wl-clipboard REDACTED-VERSION, cliphist REDACTED-VERSION, xdg-desktop-portal-gtk REDACTED-VERSION,
  libei REDACTED-VERSION, bluez REDACTED-VERSION, bluez-utils REDACTED-VERSION,
  pipewire REDACTED-VERSION, wireplumber REDACTED-VERSION → OK
- swaync running (PID REDACTED) → notification daemon present, keep it

## Packages MISSING (to install in Phase 01)
- kdeconnect, scrcpy, android-tools, syncthing
- wl-clip-persist, zenity, sshfs
- AUR: localsend-bin, localsend-cli-bin, r-quick-share, valent → all absent

## Network (important deviation from plan assumption)
- Wi-Fi chip: REDACTED-HARDWARE, REDACTED-HARDWARE → Wi-Fi 5 (802.11ac), no Wi-Fi 6
- `ip -brief -4 addr` → wlan0 UP, REDACTED-IP/24 + REDACTED-IP/24 (same subnet, DHCP)
- Network management: **iwd active + systemd-networkd active, NetworkManager INACTIVE**
  → Plan assumed NetworkManager (needed by pyquickshare). Consequence: prefer
  RQuickShare/Packet if Quick Share interop is ever attempted; document in TROUBLESHOOTING.
- `lsusb` unavailable (usbutils not installed) → BT USB topology unverified;
  `bluetoothctl 5.87` present, `bluetooth` service active.

## Firewall
- ufw inactive/absent, firewalld inactive/absent, `nft` binary present
- No active firewall → Phase 03 will write an nftables drop-in for manual review,
  NOT touch live ruleset.

## Privileges / tooling
- `sudo -n true` → password required → installs need HUMAN STEP (user runs block)
- AUR helper: `yay` at /usr/bin/yay → OK

## Phone (pending HUMAN STEP)
- Android phone, stock Android 11 / Android assumed; apps not yet installed.
- Same-SSID check + pairing deferred to Phase 04.
