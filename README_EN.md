<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/readme-icon-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="docs/readme-icon-light.png" />
    <img src="docs/readme-icon-light.png" width="110" height="110" alt="IconHub Icon" />
  </picture>
  <h1>IconHub (图标补完计划)</h1>
  <p><strong>Browse and apply custom client icons for ASUS Router WebUI &amp; mobile App</strong></p>

  <p><a href="https://github.com/Rabbit-Spec/IconHub-ASUSGO/releases"><img src="https://img.shields.io/github/v/release/Rabbit-Spec/IconHub-ASUSGO?label=Version&color=00B4D8&style=flat-square" alt="Version" /></a> <img src="https://img.shields.io/badge/Platform-KoolCenter%20hnd%20%7C%20mtk%20%7C%20qca%20%7C%20ipq32%20%7C%20ipq64-7209B7?style=flat-square" alt="Platform" /> <img src="https://img.shields.io/badge/Icons-3880%2B-0EA5E9?style=flat-square" alt="Icons" /> <img src="https://img.shields.io/badge/License-GPL--3.0-2EC4B6?style=flat-square" alt="License: GPL-3.0" /> <a href="https://space.bilibili.com/7135720"><img src="https://img.shields.io/badge/Bilibili-汤圆__Lyric-FB7299?style=flat-square" alt="Bilibili" /></a></p>

  <p><a href="README.md">简体中文</a> · <strong>English</strong></p>
</div>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/banner-dark.jpg" />
    <source media="(prefers-color-scheme: light)" srcset="docs/banner-light.jpg" />
    <img src="docs/banner-light.jpg" width="860" alt="IconHub Banner" />
  </picture>
</p>

---

## Background & Implementation

ASUS router firmware persists custom client avatars under `/jffs/usericon/<MAC>.log` as single-line Base64 Data URIs. The stock Network Map gallery focuses on generic PCs and consoles, leaving out most smart-home appliances, robot vacuums, and newer consumer devices. When a LAN holds more than 50 clients, manually cropping, background-filling, and uploading each icon one by one becomes tedious.

This plugin connects directly to [Rabbit-Spec/ASUS_Router_Icon](https://github.com/Rabbit-Spec/ASUS_Router_Icon) (`dist/icons.json` and `128x128` `dist/thumbs/`), indexing over 3,880 device icons across 19 top-level categories and 72 subcategories (Apple, Xiaomi, HUAWEI, OPPO, vivo, Samsung & Samsung IoT, Google, Microsoft, NAS, and smart home brands), and multilingual/pinyin token search. To keep browsing responsive without an external proxy, it supports jsDelivr (Fastly / Gcore / CDN), `ghfast.top`, `gh-proxy.com`, direct GitHub Raw, and custom mirror prefixes, caching the fetched index in `sessionStorage` for 30 minutes and falling back to router-side `curl` `proxy_fetch` in `iconhub_api.sh` whenever browser CORS or direct access fails.

To avoid both ASUS Router App cache desynchronization and JFFS flash exhaustion, writes (`<MAC>><dataUri>`) and resets (`<MAC>>noupload`) are submitted through the firmware-native `POST /applyapp.cgi` (`custom_usericon`) path rather than writing `/jffs/usericon/usericon_md5.json` from shell scripts. The router's own `httpd` `handle_upload_icon()` writes `.log`, incrementally maintains `usericon_md5.json` via `libjson-c`, and bumps `usericon_update_time` via `sync_profile_update_time(3)`. During Canvas encoding in `encodeImageElementToDataUri()`, icons with opaque `#F3F3F5` backgrounds are automatically exported as `image/jpeg` (quality `0.88`, shrinking payload sizes from 30KB+ PNGs to `4KB~8KB`), while icons with transparent pixels remain `image/png`. Client discovery merges `/proc/net/arp`, `dnsmasq.leases`, `dhcp_staticlist`, `custom_clientlist`, and `wl assoclist`, sorted numerically by IPv4 and batch-loaded via `get_all_client_icons` in two requests instead of `2N` serial round-trips.

---

## Installation & Uninstallation

### Supported Platforms

| Item | Details |
| :--- | :--- |
| Target Platforms | Pure-script package supporting `hnd`, `mtk`, `qca`, `ipq32`, and `ipq64` with zero native binary dependencies |
| Runtime Dependencies | Uses built-in `/bin/sh`, `awk`, `curl`, `wl`, `nvram`, and KoolCenter `dbus` |

### Offline Installation

1. Download `iconhub.tar.gz` from [Releases](https://github.com/Rabbit-Spec/IconHub-ASUSGO/releases).
2. Open your router admin interface, navigate to **SoftCenter → Offline Install**, and upload `iconhub.tar.gz`.
3. To uninstall, remove the plugin from SoftCenter or run `/koolshare/scripts/uninstall_iconhub.sh` over SSH. Existing `/jffs/usericon/` bindings are kept intact on uninstall.

---

## Usage

The browser loads the catalog by default. Router-side downloads are limited to the built-in HTTPS sources, with a 4 MiB limit for the index and 512 KiB per thumbnail. Custom mirrors are browser-only. Router fallback uses the same repository on GitHub.

Open **IconHub (图标补完计划)** in SoftCenter. The left list sorts LAN clients by IPv4 address with `All / Online / Set / Unset` quick filters while filtering out WAN/modem and cross-subnet ARP entries. Selecting a device pins its current target summary at the top of the right panel, where **Edit Device** lets you rename the client (`custom_clientlist`, preserving existing ROG/App fields) or configure DHCP static IP bindings in router mode (`dhcp_staticlist` with smooth `restart_dnsmasq` reload), and displays hostname-matched quick suggestions above the icon grid. Click any catalog icon to apply it immediately, or use **Upload Local Image** to crop and optionally fill a local picture with `#F3F3F5` at `60%~100%` scale before writing straight to the router. WebUI icons update at once; pull down to refresh the device list in the ASUS Router mobile App to sync the updated `usericon_update_time` and MD5 index.

---

## Packaging & Upstream Metadata

Package with the official `koolshare/rogsoft` `build.py` (`1.3.0`):

```bash
git clone https://github.com/Rabbit-Spec/IconHub-ASUSGO.git
cd IconHub-ASUSGO

# Build multi-platform archive from iconhub/.valid
python3 build.py

# Build single-platform archive for SoftCenter submission
python3 build.py --platform hnd
```

---

## Author & License

- **Author**: [Rabbit-Spec](https://github.com/Rabbit-Spec)
- **Bilibili**: [汤圆_Lyric](https://space.bilibili.com/7135720)
- **Icon Repository**: [Rabbit-Spec/ASUS_Router_Icon](https://github.com/Rabbit-Spec/ASUS_Router_Icon)
- **Related Projects**: [Rabbit-Spec/Portal-High-Bitrate-ASUSGO](https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO) · [Rabbit-Spec/Portal-High-Bitrate-Docker](https://github.com/Rabbit-Spec/Portal-High-Bitrate-Docker) · [Rabbit-Spec/SysPulse-macOS](https://github.com/Rabbit-Spec/SysPulse-macOS)
- **License**: Released under the GPL-3.0 License. See [LICENSE](LICENSE).
