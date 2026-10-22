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

### Verified live — 2026-10-14 (phone steps done)
- KDE Connect paired with "Android phone"; protocol version 8 (AT-01)
- ping, ring, and a test file share to the phone executed (AT-02/03/04)
- Runcommand allowlist deployed (2 safe commands); share incoming_path -> `~/continuity`
- LocalSend: quick_save on, destination `~/continuity`, tray-minimize, `--hidden` autostart

### Changed — 2026-10-14 (evening)
- Receive folder migrated `~/Downloads/continuity` -> `~/continuity` (per user request);
  kdeconnect `incoming_path`, LocalSend destination, ck-menu, docs updated and verified live
- Test results recorded in `docs/TEST_RESULTS.md`; rollback (`--restore`) + re-apply proven
- Syncthing folder PAUSED on laptop: phone side pointed the share at its entire internal
  storage (6,046 files / ~6.9 GB, 6,046 pull errors). Transfer stopped, nothing deleted.
  Fix deferred by user: recreate folder pair with dedicated `Sync/continuity` path
- AT-11 blocked: stale wireless-debug port (rotates); requires fresh pairing-dialog values
- Mirror pipeline completed: USB → `adb tcpip REDACTED-ADB-PORT` → wireless mirror running; `ck-mirror`
  now prefers the wireless device and gained `--setup-usb` for post-reboot recovery

### Wrapped — 2026-10-14 (v0.9.1)
- USB mirroring: `ck-mirror --usb` / `--wifi`; USB is now preferred automatically when the
  cable is attached; live session switched from Wi-Fi to USB
- Repo scrubbed of local IPs / device serials before the public push
- Pushed to `github.com:X-Xer0/Continuity` (main + tag v0.9.1)

### Changed — 2026-10-22 (v0.9.2)
- **Fixed LocalSend startup crash**: `ls_quick_save` is a QuickSaveMode string
  (`off|on|paired`), not a bool. The apply script wrote `true`, producing
  "type 'bool' is not a subtype of type 'String?'" on every login. It now writes `"on"`;
  a `ck-doctor` check validates the preference types; the live prefs file was repaired
  and LocalSend startup verified clean.
- **Removed Syncthing support** (user uninstalled the phone app): packages list, firewall
  rules (ufw/firewalld/nftables), preflight, ck-status, ck-doctor, ck-menu, uninstall
  helper, android checklist, README/architecture/capability/runbook/security/
  troubleshooting/acceptance docs. Laptop service disabled; no data deleted.
- Tagged v0.9.2 and pushed to GitHub.

