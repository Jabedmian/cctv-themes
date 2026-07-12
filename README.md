<div align="center">

# 🎨 CCTV-Themes for Proxmox VE

**A professional theme collection inspired by leading CCTV, networking, and VoIP brands**

Hikvision • Dahua • Uniview • Cisco • UniFi • Ruijie • Grandstream • Fanvil • Yealink • Zycoo • Avaya • Mikrotik • ELV + Aurora Collection

![Proxmox](https://img.shields.io/badge/Proxmox%20VE-8.x%20%7C%209.x-orange)
![License](https://img.shields.io/badge/license-MIT-blue)
![Themes](https://img.shields.io/badge/themes-27-brightgreen)

</div>

---

## ✨ Features

- 🎨 **27+ professionally designed themes** — dark and light variants
- 🔌 **Native integration** — appears in Proxmox's built-in Color Theme selector
- 🖥️ **Zero UI disruption** — pure CSS, no JavaScript hacks
- 🔄 **Safe install/uninstall** — automatic backups, one-command restore
- 🏢 **Brand-inspired palettes** — perfect for surveillance/VoIP homelabs
- ⚡ **Lightweight** — under 100KB total

## 📦 Included Themes

### Aurora Collection (original designs)
- Aurora Cyan / Blue / Purple / Green — Dark & Light variants

### CCTV Brands
- Hikvision Dark • Dahua Dark • Uniview Dark

### Networking Brands
- Cisco Dark/Light • UniFi Dark/Light • Ruijie Dark • Mikrotik Dark

### VoIP / PBX Brands
- Fanvil Dark • Grandstream Dark • Yealink Dark • Zycoo Dark • Avaya Dark

### Homelab
- ELV Homelab Dark & Light

## 🚀 Installation

### One-liner (recommended)
```bash
bash <(curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/cctv-themes/main/install.sh) install
```

### Manual install
```bash
git clone https://github.com/YOUR_USERNAME/cctv-themes.git
cd cctv-themes
chmod +x install.sh
./install.sh install
```

After install:
1. Clear your browser cache
2. Reload Proxmox Web UI
3. Top-right corner → your username → **Color Theme**
4. Pick your theme 🎉

## 🔄 Update / Uninstall

```bash
./install.sh update     # After Proxmox updates
./install.sh uninstall  # Remove all themes
```

## 🛠️ Create Your Own Theme

Every theme is a single CSS file. Start by copying one:

```bash
cp themes/aurora-cyan-dark.css themes/mytheme-dark.css
nano themes/mytheme-dark.css
```

Change the first line to your theme name:
```css
/*!My Custom Theme*/
```

Adjust the CSS variables at the top and reinstall.

## ⚠️ Compatibility

- ✅ Proxmox VE 8.x
- ✅ Proxmox VE 9.x
- ⚠️ Re-run `./install.sh update` after every Proxmox update (`apt upgrade`)

## 📸 Screenshots

_Coming soon — see the `/screenshots` folder_

## 📜 Disclaimer

This project is an **independent, community-made theme collection** and is **not affiliated with, endorsed by, or sponsored by** Hikvision, Dahua, Uniview, Cisco, Ubiquiti, Ruijie, Grandstream, Fanvil, Yealink, Zycoo, Avaya, Mikrotik, or Proxmox Server Solutions GmbH.

All brand names, logos, and trademarks belong to their respective owners. Colors are used only as visual inspiration for CSS themes. No official brand assets, logos, or graphics are included.

## 📄 License

MIT License — free to use, modify, and share. See [LICENSE](LICENSE).

## 🙏 Credits

- Inspired by [PVEDiscordDark](https://github.com/Weilbyte/PVEDiscordDark) and [Proxmorph](https://github.com/IT-BAER/proxmorph)
- Built by the homelab community, for the homelab community 💜

---

<div align="center">

**⭐ If you enjoy this project, please star the repo!**

</div>
