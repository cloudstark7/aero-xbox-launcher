#!/usr/bin/env bash
# User-local installer for aero-xbox-launcher (no root required)
set -euo pipefail

APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
DESKTOP_DIR="${HOME}/.local/share/applications"
HYPR_DIR="${HOME}/.config/hypr"

MIRROR="https://geo.mirror.pkgbuild.com"

install_local_pygobject() {
  echo "==> PyGObject bulunamadı, kullanıcı dizinine kuruluyor (sudo gerekmez)..."
  local tmp
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' RETURN
  mkdir -p "${HOME}/.local/lib/python$(python3 -c 'import sys; print("%d.%d" % sys.version_info[:2])')/site-packages" \
           "${HOME}/.local/lib/girepository-1.0"

  local pkg ver
  for spec in \
    "extra/python-gobject:3.58.2-1" \
    "extra/gobject-introspection-runtime:1.86.0-2" \
    "extra/libgirepository:1.86.0-2"; do
    pkg="${spec%%:*}"
    ver="${spec##*:}"
    curl -fsSL -o "$tmp/pkg.tar.zst" "${MIRROR}/${pkg%%/*}/os/x86_64/${pkg##*/}-${ver}-x86_64.pkg.tar.zst"
    bsdtar -xf "$tmp/pkg.tar.zst" -C "$tmp"
    if [[ -d "$tmp/usr/lib/python"*/site-packages ]]; then
      cp -a "$tmp/usr/lib/python"*/site-packages/. "${HOME}/.local/lib/python$(python3 -c 'import sys; print("%d.%d" % sys.version_info[:2])')/site-packages/"
    fi
    if [[ -d "$tmp/usr/lib/girepository-1.0" ]]; then
      cp -a "$tmp/usr/lib/girepository-1.0/." "${HOME}/.local/lib/girepository-1.0/"
    fi
    if compgen -G "$tmp/usr/lib/libgirepository*" > /dev/null; then
      cp -a "$tmp/usr/lib/libgirepository"* "${HOME}/.local/lib/"
    fi
    rm -rf "$tmp/usr" "$tmp/pkg.tar.zst"
  done
}

if ! python3 -c "import gi; gi.require_version('Gtk', '3.0'); from gi.repository import Gtk" >/dev/null 2>&1; then
  install_local_pygobject
fi

mkdir -p "$BIN_DIR" "$DESKTOP_DIR" "$HYPR_DIR"
install -Dm755 "${APP_DIR}/src/xbox-launcher" "${BIN_DIR}/xbox-launcher"
install -Dm644 "${APP_DIR}/src/xbox-launcher.desktop" "${DESKTOP_DIR}/xbox-launcher.desktop"
install -Dm644 "${APP_DIR}/hyprland/aero-xbox-launcher.lua" "${HYPR_DIR}/aero-xbox-launcher.lua"

echo "==> Kurulum tamamlandı: ${BIN_DIR}/xbox-launcher"
echo
echo "Hyprland 0.57 (Lua) ile entegre etmek için ~/.config/hypr/hyprland.lua içine ekleyin:"
echo '    require("aero-xbox-launcher")'
echo "Ardından: hyprctl reload"
echo
echo "Kısayollar: Super+R  ·  Ctrl+Esc (çıkış)  ·  Ctrl+Shift+Esc (menüye dönüş)"
