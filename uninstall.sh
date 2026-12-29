#!/usr/bin/env bash
set -euo pipefail

rm -f "${HOME}/.local/bin/xbox-launcher" \
      "${HOME}/.local/share/applications/xbox-launcher.desktop" \
      "${HOME}/.config/hypr/aero-xbox-launcher.lua"
echo "==> aero-xbox-launcher kullanıcı dosyaları kaldırıldı."
echo "    ~/.config/hypr/hyprland.lua içindeki require(\"aero-xbox-launcher\") satırını elle silin."
