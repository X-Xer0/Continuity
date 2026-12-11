#!/usr/bin/env bash
# 20-firewall.sh — continuity-kit firewall helper.
# Detects ufw / firewalld and prints (or applies with --yes) the scoped rules.
# If no firewall manager is active, points at the manual nftables template.
# Usage:
#   ./install/20-firewall.sh          # show what would be done
#   ./install/20-firewall.sh --yes    # apply rules (prompts for sudo)
#
# Port values are intentionally not hardcoded in this public repo. They are
# loaded from the gitignored .local-reference/ports.env (CK_KDECONNECT_PORTS_UFW,
# CK_KDECONNECT_PORTS_FW, CK_LOCALSEND_PORT) when present.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
YES=0
[[ "${1:-}" == "--yes" ]] && YES=1

[[ -f "$REPO/.local-reference/ports.env" ]] && source "$REPO/.local-reference/ports.env"
KDE_UFW="${CK_KDECONNECT_PORTS_UFW:-<kdeconnect-ports>}"
KDE_FW="${CK_KDECONNECT_PORTS_FW:-<kdeconnect-ports>}"
LS_PORT="${CK_LOCALSEND_PORT:-<localsend-port>}"

need_ports() {
  [[ -n "${CK_KDECONNECT_PORTS_UFW:-}" && -n "${CK_KDECONNECT_PORTS_FW:-}" && -n "${CK_LOCALSEND_PORT:-}" ]] || {
    echo "20-firewall: port variables not set (see .local-reference/ports.env)" >&2
    exit 2
  }
}

ufw_active=0; fw_active=0
systemctl is-active --quiet ufw 2>/dev/null && ufw_active=1
systemctl is-active --quiet firewalld 2>/dev/null && fw_active=1

if ((ufw_active)); then
  echo "ufw detected (active). Rules:"
  cat <<EOF
  sudo ufw allow $KDE_UFW/tcp comment 'kdeconnect'
  sudo ufw allow $KDE_UFW/udp comment 'kdeconnect'
  sudo ufw allow $LS_PORT/tcp comment 'localsend'
  sudo ufw allow $LS_PORT/udp comment 'localsend'
EOF
  if ((YES)); then
    need_ports
    sudo -v
    sudo ufw allow "$KDE_UFW/tcp" comment 'kdeconnect'
    sudo ufw allow "$KDE_UFW/udp" comment 'kdeconnect'
    sudo ufw allow "$LS_PORT/tcp" comment 'localsend'
    sudo ufw allow "$LS_PORT/udp" comment 'localsend'
    sudo ufw status numbered
  fi
elif ((fw_active)); then
  echo "firewalld detected (active). Rules:"
  cat <<EOF
  sudo firewall-cmd --permanent --add-port=$KDE_FW/tcp --add-port=$KDE_FW/udp
  sudo firewall-cmd --permanent --add-port=$LS_PORT/tcp --add-port=$LS_PORT/udp
  sudo firewall-cmd --reload
EOF
  if ((YES)); then
    need_ports
    sudo -v
    sudo firewall-cmd --permanent --add-port="$KDE_FW/tcp" --add-port="$KDE_FW/udp"
    sudo firewall-cmd --permanent --add-port="$LS_PORT/tcp" --add-port="$LS_PORT/udp"
    sudo firewall-cmd --reload
    sudo firewall-cmd --list-ports
  fi
else
  echo "no active ufw/firewalld manager detected."
  if command -v nft >/dev/null 2>&1; then
    echo "nftables binary present but no active ruleset managed here."
  fi
  echo "reference template (manual review, do NOT paste blindly):"
  echo "  $REPO/configs/firewall/nftables-continuity.conf"
  echo "nothing changed. This is expected on this machine (no active firewall)."
fi
