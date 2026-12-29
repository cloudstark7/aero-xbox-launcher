# Aero Xbox Launcher

Xbox Series S tarzı kutucuklu, tam ekran uygulama başlatıcı — Frutiger Aero cam/parlaklık paletiyle.
Hyprland (Wayland) için GTK3 tabanlıdır; ek bir başlatıcı paketine ihtiyaç duymaz.

## Özellikler

- **Kutucuklu Xbox paneli**: `SABİTLENENLER` büyük kutucukları + `TÜM UYGULAMALAR` küçük kutucukları, kurulu `.desktop` dosyalarını otomatik tarar.
- **Şeffaf arayüz**: Arka plandaki duvar kağıdı bulanık olmadan net görünür (`no_blur = true`).
- **Anlık arama**: Herhangi bir yere yazmaya başlayınca arama açılır; ok tuşları / `Enter` ile gezinme ve başlatma.
- **Tam ekran uygulama**: Kutucuktan açılan uygulama otomatik tam ekran olur.
- **Güç / oturum arayüzü**: Alt çubukta ve aramada **Uyku Modu**, **Kapat**, **Yeniden Başlat**, **Oturumu Kapat**; onay penceresi sonrası `loginctl` ile çalışır.
- **Klavye kısayolları**: `Ctrl+Esc` çıkış, `Ctrl+Shift+Esc` açık uygulamayı kapatıp menüye dönüş.

## Gereksinimler

- Arch Linux (veya uyumlu dağıtım): `gtk3`, `python`, `python-gobject`, `adwaita-icon-theme`, `systemd`
- İsteğe bağlı: `hyprland` (0.57+ Lua yapılandırma), `kitty` (terminal uygulamaları için)

## Kurulum

### 1) `install.sh` ile (kök yetkisi gerekmez)

```bash
curl -fsSL https://raw.githubusercontent.com/cloudstark7/aero-xbox-launcher/main/install.sh | bash
```

Betik `python-gobject` yoksa kullanıcı dizinine indirip kurar; `xbox-launcher` ve `.desktop` dosyasını `~/.local/bin` / `~/.local/share/applications` altına yerleştirir, Hyprland entegrasyon dosyasını `~/.config/hypr/aero-xbox-launcher.lua` olarak kopyalar.

### 2) Arch PKGBUILD / AUR tarzı

```bash
git clone https://github.com/cloudstark7/aero-xbox-launcher.git
cd aero-xbox-launcher
makepkg -si
# veya: yay -S aero-xbox-launcher
```

### 3) Hyprland entegrasyonu

`~/.config/hypr/hyprland.lua` dosyasının sonuna ekleyin:

```lua
require("aero-xbox-launcher")
```

Ardından `hyprctl reload` çalıştırın. (Paketle kurulduysa dosya `/usr/share/aero-xbox-launcher/aero-xbox-launcher.lua` yolundadır; `install.sh` onu otomatik `~/.config/hypr/` içine kopyalar.)

## Kullanım

| Tuş | İşlev |
|---|---|
| `Super + R` / `Super + Boşluk` | Tam ekran kutucuklu başlatıcı |
| `Ctrl + Esc` | Başlatıcıdan çık |
| `Ctrl + Shift + Esc` | Açık uygulamayı kapatıp menüye dön |
| `↑ ↓ ← →` | Kutucuklar arasında gezin |
| Yazmaya başla / `Enter` | Anlık arama / seçili uygulamayı veya güç işlemini başlat |
| `Esc` | Onay penceresini / başlatıcıyı kapat |

## Kaldırma

- `install.sh` ile kurulduysa: `./uninstall.sh` ve `hyprland.lua` içindeki `require` satırını silin.
- Paketle kurulduysa: `sudo pacman -R aero-xbox-launcher`

## Lisans

MIT — bkz. [LICENSE](LICENSE).
