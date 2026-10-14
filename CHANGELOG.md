# Changelog

## [Unreleased]

### Added — 2026-10-14
- Phase 00: repo scaffold, live recon report (`docs/RECON.md`), ADRs, discrepancies log
- Phase 01: idempotent package installer + preflight script; package set verified
  (kdeconnect REDACTED-VERSION, scrcpy REDACTED-VERSION, android-tools 37, syncthing REDACTED-VERSION, localsend REDACTED-VERSION)
- Phase 02: Hyprland UserConfigs integration (`02-Continuity.conf` + source line),
  waybar module + include wiring, safe `--apply/--restore` config writer,
  wl-clip-persist running; kdeconnectd running
- Phase 03: firewall helper + nftables template (no active firewall on this machine)
- Phase 09: `ck-menu`, `ck-status`, `ck-doctor`, `ck-send`, `ck-mirror` live in `~/.local/bin`
- Phase 11 (partial): safe uninstall helper, security/runbook/capability/troubleshooting docs
- Syncthing user service enabled and active; device ID available via `syncthing device-id`
