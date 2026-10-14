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

## Preflight 2026-10-14T16:51:09REDACTED-TZ
```
== continuity-kit preflight 2026-10-14T16:51:08REDACTED-TZ ==

== system ==

$ uname -r
REDACTED-VERSION

$ grep -E ^(ID|PRETTY_NAME)= /etc/os-release
PRETTY_NAME="Arch Linux"
ID=arch
session=wayland desktop=Hyprland

== compositor ==

$ hyprctl version
Hyprland REDACTED-VERSION built from branch vREDACTED-VERSION at commit REDACTED-COMMIT clean ([gha] Nix: update inputs).
Date: Wed Aug 5 14:13:21 2026
Tag: vREDACTED-VERSION, commits: REDACTED

Libraries:
Hyprgraphics: built against 0.5.1, system has 0.5.1
Hyprutils: built against 0.14.2, system has 0.14.2
Hyprcursor: built against 0.1.13, system has 0.1.13
Hyprlang: built against 0.6.8, system has 0.6.8
Aquamarine: built against 0.15.1, system has 0.15.1

Version ABI string: REDACTED-COMMIT_aq_0.15_hu_0.14_hg_0.5_hc_0.1_hlg_0.6
no flags were set


$ hyprctl configerrors



== packages ==
kdeconnect REDACTED-VERSION
scrcpy REDACTED-VERSION
android-tools REDACTED-VERSION
syncthing REDACTED-VERSION
wl-clipboard 1:REDACTED-VERSION
cliphist 1:REDACTED-VERSION
wl-clip-persist REDACTED-VERSION
zenity REDACTED-VERSION
sshfs REDACTED-VERSION
bluez REDACTED-VERSION
bluez-utils REDACTED-VERSION
pipewire 1:REDACTED-VERSION
wireplumber 0.5.18-1
xdg-desktop-portal-hyprland REDACTED-VERSION
xdg-desktop-portal-gtk REDACTED-VERSION
libei REDACTED-VERSION
shellcheck REDACTED-VERSION

== user services ==
xdg-desktop-portal               active
xdg-desktop-portal-hyprland      active
syncthing.service                active

== system services ==
bluetooth                        active
iwd                              active
systemd-networkd                 active
NetworkManager                   inactive

== processes ==
kdeconnectd: running
swaync: running
mako: not running
dunst: not running
waybar: running
Hyprland: running

== network ==

$ ip -brief -4 addr
lo               UNKNOWN        127.0.0.1/8 
REDACTED-IFACE      UNKNOWN        REDACTED-IP/24 metric 100 

== tools ==
yay              present
paru             absent
nft              present
ufw              absent
firewall-cmd     absent
adb              present
scrcpy           present
syncthing        present
kdeconnect-cli   present
wl-copy          present
wofi             absent
rofi             present
localsend        present
localsend-cli    present

== privileges ==
non-interactive sudo: needs password (HUMAN STEP for installs)

== end ==
```
