# Maintainer: cloudstark7
pkgname=aero-xbox-launcher
pkgver=1.0.0
pkgrel=1
pkgdesc='Xbox Series S style fullscreen tile launcher with Frutiger Aero styling for Hyprland (GTK3/Wayland)'
arch=('any')
url='https://github.com/cloudstark7/aero-xbox-launcher'
license=('MIT')
depends=('gtk3' 'python' 'python-gobject' 'adwaita-icon-theme' 'systemd')
optdepends=('hyprland: fullscreen rules and Ctrl+Esc / Ctrl+Shift+Esc integration'
            'kitty: terminal applications launched from tiles')
source=("git+${url}.git#tag=v${pkgver}")
sha256sums=('SKIP')

package() {
  install -Dm755 "${srcdir}/${pkgname}/src/xbox-launcher" \
                 "${pkgdir}/usr/bin/xbox-launcher"
  install -Dm644 "${srcdir}/${pkgname}/src/xbox-launcher.desktop" \
                 "${pkgdir}/usr/share/applications/xbox-launcher.desktop"
  install -Dm644 "${srcdir}/${pkgname}/hyprland/aero-xbox-launcher.lua" \
                 "${pkgdir}/usr/share/${pkgname}/aero-xbox-launcher.lua"
  install -Dm644 "${srcdir}/${pkgname}/README.md" \
                 "${pkgdir}/usr/share/doc/${pkgname}/README.md"
  install -Dm644 "${srcdir}/${pkgname}/LICENSE" \
                 "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
