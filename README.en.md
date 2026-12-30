<div align="center">

# Offline Bopomofo Keyboard (`bopomofo.koplugin`)

**No Wi-Fi, no Pinyin—Taiwanese Daqian Bopomofo right on your e-reader.**

170K+ bundled Taiwanese phrases with low-flash partial refreshes, built for low-memory e-ink devices.<br />
**Search books, look up words, write notes, and toggle Traditional / Simplified in one tap.**

[![Release](https://img.shields.io/github/v/release/aminztw/bopomofo.koplugin?label=Release&style=flat-square&color=2f363d)](https://github.com/aminztw/bopomofo.koplugin/releases/latest)
[![Platforms](https://img.shields.io/badge/Platforms-Kindle%20%7C%20Kobo%20%7C%20Android%20%7C%20PocketBook-586069?style=flat-square)](#install)
[![License](https://img.shields.io/badge/License-AGPL--3.0-586069?style=flat-square)](LICENSE)

[⬇️ Download Latest](https://github.com/aminztw/bopomofo.koplugin/releases/latest/download/bopomofo.koplugin.zip) · [🚀 Quick Install](#install) · [📱 Compatibility](#compatibility) · [🙏 Credits &amp; License](#credits) · [🌐 繁體中文](README.md)

<br />

<img src="doc/screenshots/hero.png" width="880" alt="Offline Bopomofo keyboard screenshots: Traditional Daqian layout, live Simplified toggle, and fullwidth punctuation page" />

</div>

---

Taking notes or searching a Chinese title on an e-reader shouldn't force you into Pinyin or a phone. **Offline Bopomofo Keyboard** brings the familiar Taiwanese Daqian Zhuyin layout directly into KOReader—**100% offline, gentle on battery, and responsive even on older Kindle and Kobo hardware**.

## 1. 170K+ Offline Phrases &amp; Low-Flash E-Ink Feel

The entire SQLite phrase dictionary lives locally inside the plugin, so airplane mode never stops you from typing. Only the **candidate bar partially refreshes** as you compose, avoiding distracting full-screen flashes. Disable **Flash keyboard** (Settings → Screen → Virtual keyboard) for an even snappier feel.

| <img src="doc/screenshots/zh-tw-zhuyin.png" width="240" alt="Offline Daqian Bopomofo keyboard screenshot" /> |
| :---: |
| **Offline Daqian Bopomofo**<br />170K+ bundled phrases with partial candidate-bar updates |

## 2. Touch-First Details: Smart Space, Swipes &amp; In-Syllable Fixes

- **Smart Space**: Adds 1st tone (`ˉ`) when an untoned syllable has a 1st-tone reading; otherwise commits the top candidate.
- **Swipe digits &amp; punctuation**: Swipe up on Row 1 for `1–0` and `-`; swipe on `，` / `。` for `！`, `？`, `、`, `：`, `；`, `「」`, `『』`, `（）`, `《》`, `…`.
- **Fullwidth symbol page**: Tap **`符`** in the bottom-left corner for direct access to numbers and Taiwanese fullwidth punctuation.
- **In-syllable correction &amp; progressive commit**: Retype any initial, medial, final, or tone without backspacing; commit a prefix phrase while keeping remaining syllables active.

| <img src="doc/screenshots/zh-tw-zhuyin-symbols.png" width="240" alt="Fullwidth Taiwanese punctuation keyboard page screenshot" /> |
| :---: |
| **Fullwidth Punctuation &amp; Symbols**<br />Tap `符` for `「」『』《》…` and digits |

## 3. Live Traditional / Simplified Toggle &amp; Smart Fallback

Tap **`繁` / `简`** in the bottom row to switch scripts live—great for searching Simplified e-books with Zhuyin—and remember your preference automatically. Tap **`⌄`** to expand more candidates, manage or clear choice history in layout-specific keyboard settings, and count on automatic fallback to English/numeric keyboards in password and number fields.

| <img src="doc/screenshots/zh-tw-zhuyin-simplified.png" width="240" alt="Simplified output toggle screenshot showing 学校" /> |
| :---: |
| **Live Script Switch**<br />Toggle `繁 → 简` to output `学校` directly from Zhuyin |

---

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

## 🧭 KOReader TW Plugin Ecosystem

| Project | Highlights |
| --- | --- |
| **[KOReader TW](https://github.com/aminztw/koreader-tw)** | Traditional Chinese vertical reading &amp; color e-ink tuning, bundling all four plugins below |
| **[KaiJuan Library](https://github.com/aminztw/kaijuan.koplugin)** | Browse free legal Chinese catalogs &amp; private OPDS over Wi-Fi as clean offline books |
| **[Pocket Dictionary](https://github.com/aminztw/pocketdictionary.koplugin)** | Official MOE dictionaries, vertical Moedict mode, cross-script lookup &amp; native sync |
| **[TC Font Manager](https://github.com/aminztw/tcfontman.koplugin)** | One-tap Wi-Fi installer for open-source TC, S2T, CNS Ext-B &amp; Bopomofo fonts |
| **Offline Bopomofo** *(This plugin)* | 170K+ phrase Daqian Zhuyin keyboard with low-flash updates &amp; live T/S toggle |

<a id="credits"></a>
## 🙏 Dictionary Credits &amp; License

- Licensed under **AGPLv3** ([`LICENSE`](LICENSE)).
- Built from [McBopomofo](https://github.com/openvanilla/McBopomofo) (`3.1.1`), libtabe, and [OpenCC](https://github.com/BYVoid/OpenCC) (`1.1.9`). See [`BOPOMOFO_DICTIONARY_CREDITS.md`](BOPOMOFO_DICTIONARY_CREDITS.md) and [`licenses/`](licenses/).
- Rebuild dictionary: `python3 tools/build_bopomofo_dictionary.py --output bopomofo_dictionary.sqlite3`
