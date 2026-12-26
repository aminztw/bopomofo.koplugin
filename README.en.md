<div align="center">

# bopomofo.koplugin — Offline Bopomofo Keyboard

An offline Taiwanese Bopomofo (Zhuyin) keyboard with 170K+ phrases, built to run smoothly on low-memory e-ink readers.

[![Release](https://img.shields.io/github/v/release/aminztw/bopomofo.koplugin?label=Release&style=flat-square&color=2f363d)](https://github.com/aminztw/bopomofo.koplugin/releases/latest)
[![Platforms](https://img.shields.io/badge/Platforms-Kindle%20%7C%20Kobo%20%7C%20Android%20%7C%20PocketBook-586069?style=flat-square)](#install)
[![License](https://img.shields.io/badge/License-AGPL--3.0-586069?style=flat-square)](LICENSE)

[⬇️ Download Latest](https://github.com/aminztw/bopomofo.koplugin/releases/latest/download/bopomofo.koplugin.zip) · [🚀 Quick Install](#install) · [⭐ Features & Usage](#features) · [📱 Compatibility](#compatibility) · [🌐 繁體中文](README.md)

</div>

---

| <img src="doc/screenshots/zh-tw-zhuyin.png" width="280" alt="Offline Bopomofo keyboard screenshot" /> |
| :---: |
| **Offline Bopomofo Keyboard**<br />170K+ bundled phrases with partial candidate-bar refreshes |

<a id="features"></a>
## ⭐ Features & Usage

- **Offline & low-flash**: Bundled 170K+ phrase SQLite dictionary with partial candidate-bar updates. Turn off **Flash keyboard** (Settings → Screen → Virtual keyboard) for even snappier typing.
- **Smart Space**: Adds 1st tone (`ˉ`) when an untoned syllable has a 1st-tone reading; otherwise commits the top candidate.
- **Swipe digits & punctuation**: Swipe up on Row 1 for `1–0` and `-`; swipe on `，` / `。` for `！`, `？`, `、`, `：`, `；`, `「」`, `『』`, `（）`, `《》`, `…`.
- **In-syllable correction & progressive commit**: Retype any initial, medial, final, or tone without backspacing; commit a prefix phrase while keeping remaining syllables active.
- **T/S toggle & choice history**: Tap **繁** / **简** to switch scripts live, and tap **⌄** to expand candidates. Toggle or clear choice history under layout-specific keyboard settings.
- **Auto fallback**: Password and numeric fields automatically switch back to English/numeric keyboards.

<a id="install"></a>
## 🚀 Quick Install

> [!TIP]
> **[KOReader TW](https://github.com/aminztw/koreader-tw)** already bundles this plugin and sets it as the default keyboard.

1. Download **[bopomofo.koplugin.zip](https://github.com/aminztw/bopomofo.koplugin/releases/latest/download/bopomofo.koplugin.zip)** (or from [Releases](https://github.com/aminztw/bopomofo.koplugin/releases/latest) / `git clone`) and unzip it.
2. Copy `bopomofo.koplugin/` into your KOReader `plugins/` folder (`main.lua`, `_meta.lua`, and `bopomofo_dictionary.sqlite3` directly inside):

   | Device | Path |
   | --- | --- |
   | **Kindle** | `koreader/plugins/bopomofo.koplugin/` |
   | **Kobo** | `.adds/koreader/plugins/bopomofo.koplugin/` (show hidden files) |
   | **Android** | `/sdcard/koreader/plugins/bopomofo.koplugin/` |
   | **PocketBook** | `system/config/koreader/plugins/bopomofo.koplugin/` (varies by model) |

3. Restart KOReader, then enable **中文（注音） (ㄅ)** under **Settings → Screen → Virtual keyboard → Keyboard layouts** (long-press to set as default).

> [!NOTE]
> **Upgrading from `zhuyin.koplugin`**: Remove the old `plugins/zhuyin.koplugin/` folder; existing settings and choice history migrate automatically.

<a id="compatibility"></a>
## 📱 Compatibility

- Supports **upstream KOReader** (tested on `v2026.07.2`, `v2026.10.1`, `v2026.12.x`) and **[m-tky/koreader-tategumi](https://github.com/m-tky/koreader-tategumi)**; safely auto-skips if already bundled in **KOReader TW**.
- Disabling or deleting the plugin safely falls back to the English keyboard without losing choice history.

## 🧩 Related Plugins & KOReader TW

| Project | Description |
| --- | --- |
| **[KOReader TW](https://github.com/aminztw/koreader-tw)** | Traditional Chinese vertical-reading fork (bundles all four plugins) |
| [kaijuan.koplugin](https://github.com/aminztw/kaijuan.koplugin) | Search, browse, and download legal Chinese ebooks over Wi-Fi |
| [pocketdictionary.koplugin](https://github.com/aminztw/pocketdictionary.koplugin) | Offline MOE & multilingual dictionaries with native reader export |
| [tcfontman.koplugin](https://github.com/aminztw/tcfontman.koplugin) | Download 15 free TC, S2T, and Bopomofo fonts over Wi-Fi |

## 🙏 Dictionary Credits & License

- Licensed under **AGPLv3** ([`LICENSE`](LICENSE)).
- Built from [McBopomofo](https://github.com/openvanilla/McBopomofo) (`3.1.1`), libtabe, and [OpenCC](https://github.com/BYVoid/OpenCC) (`1.1.9`). See [`BOPOMOFO_DICTIONARY_CREDITS.md`](BOPOMOFO_DICTIONARY_CREDITS.md) and [`licenses/`](licenses/).
- Rebuild dictionary: `python3 tools/build_bopomofo_dictionary.py --output bopomofo_dictionary.sqlite3`
