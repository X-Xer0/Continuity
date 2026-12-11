# RECON — environment summary (public version)

> Scrubbed public summary. The full dated recon output (exact package
> versions, addresses, hardware inventory) is kept only in the gitignored
> `.local-reference/` directory, for local agents.

## Session / compositor
- Wayland session on Hyprland; desktop portals active; compositor config clean

## Network
- Wi-Fi 5 (802.11ac)
- Network management: **iwd + systemd-networkd active, NetworkManager inactive**
  → prefer tools that are network-manager-agnostic; document deviations in
  `docs/TROUBLESHOOTING.md`.

## Firewall
- No active firewall manager (ufw/firewalld absent; `nft` binary present)
- `configs/firewall/nftables-continuity.conf` is a manual-review template only.

## Privileges / tooling
- `sudo` requires a password → installs are a human step (scripts print the
  exact commands instead of piping passwords).
- An AUR helper is available for the few AUR packages this kit needs.

## Phone
- Android phone; pairing and on-device steps are listed in
  `android/CHECKLIST.md`. Status of each capability: `docs/CAPABILITY_MATRIX.md`.

## Tooling in use
kdeconnect, scrcpy, android-tools, wl-clipboard, cliphist, wl-clip-persist,
bluez, pipewire, wireplumber, xdg-desktop-portal-hyprland, xdg-desktop-portal-gtk,
libei, shellcheck, adb, kdeconnect-cli, rofi, localsend / localsend-cli.
