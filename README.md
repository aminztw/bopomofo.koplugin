<div align="center">

# bopomofo.koplugin — 離線注音鍵盤

專為電子紙打造的離線大千注音虛擬鍵盤：內建 17 萬筆台灣常用詞庫、免連網，支援局部重繪、同位修正、漸進選字、智慧空白鍵、上滑數字標點、選字記憶與繁簡即時切換。

[![Release](https://img.shields.io/github/v/release/aminztw/bopomofo.koplugin?label=Release&style=flat-square&color=2f363d)](https://github.com/aminztw/bopomofo.koplugin/releases/latest)
[![Platforms](https://img.shields.io/badge/Platforms-Kindle%20%7C%20Kobo%20%7C%20Android%20%7C%20PocketBook-586069?style=flat-square)](#快速安裝)
[![License](https://img.shields.io/badge/License-AGPL--3.0-586069?style=flat-square)](LICENSE)

[⬇️ 下載最新版](https://github.com/aminztw/bopomofo.koplugin/releases/latest/download/bopomofo.koplugin.zip) · [🚀 快速安裝](#快速安裝) · [⭐ 核心特色](#核心特色) · [⌨️ 使用說明](#使用說明) · [📱 相容性](#相容性) · [🌐 English](#english)

</div>

---

| <img src="doc/screenshots/zh-tw-zhuyin.png" width="280" alt="離線注音鍵盤實機截圖" /> |
| :---: |
| **離線大千注音鍵盤**<br />免連網查 17 萬筆台灣詞庫，局部更新候選列減少閃爍 |

<a id="核心特色"></a>
## ⭐ 核心特色

- **免連網、低記憶體也順暢**：內建 17 萬筆台灣常用詞庫，在低記憶體的舊款閱讀器上也能流暢輸入。
- **專為電子紙最佳化**：打字時只局部更新候選列以減少整頁閃爍；搭配關閉「按鍵閃爍」後跟手度更佳。
- **智慧操作少按很多鍵**：支援同位修正、多音節漸進選字、智慧空白鍵（一聲／送出首選）、上滑數字與常用全形標點。
- **繁簡即時切換＋選字記憶**：點左下角 **繁**／**简** 即可切換候選字輸出，並持久化記住你常用的選字順序。
- **密碼與數字欄自動切換**：遇到密碼或數值輸入欄會自動切回英文／數字鍵盤，不影響登入與操作。

<a id="快速安裝"></a>
## 🚀 快速安裝

> [!TIP]
> 若使用繁中直排版 **[KOReader TW](https://github.com/aminztw/koreader-tw)**，本外掛**已內建並設為預設鍵盤**，不需要另外下載安裝。

1. **下載外掛**：直接下載最新版 **[bopomofo.koplugin.zip](https://github.com/aminztw/bopomofo.koplugin/releases/latest/download/bopomofo.koplugin.zip)**（也可前往 [Releases 頁面](https://github.com/aminztw/bopomofo.koplugin/releases/latest) 查看版本紀錄；開發者也可用 `git clone` 取得原始碼）。解壓縮後會直接得到 `bopomofo.koplugin/` 資料夾。
2. **放進 KOReader `plugins/` 目錄**：
   - **Kindle**：`koreader/plugins/bopomofo.koplugin/`
   - **Kobo**：`.adds/koreader/plugins/bopomofo.koplugin/`（看不到 `.adds` 的話，請先在電腦開啟「顯示隱藏檔案」）
   - **Android**：`/sdcard/koreader/plugins/bopomofo.koplugin/`
   - **PocketBook**：`system/config/koreader/plugins/bopomofo.koplugin/`（或視機型路徑放置）
   - 確認資料夾第一層直接看得到 `main.lua`、`_meta.lua` 與 `bopomofo_dictionary.sqlite3`（不要多套一層資料夾）。
3. **重啟並啟用**：重新啟動 KOReader，打開任意輸入框或進入頂部選單：**設定 → 螢幕 → 虛擬鍵盤 → 鍵盤配置**，勾選 **中文（注音） (ㄅ)**（長按可設為預設鍵盤）。

> [!NOTE]
> **從舊版 `zhuyin.koplugin` 升級**：請先刪除設備中的舊資料夾 `plugins/zhuyin.koplugin/`，原有鍵盤設定與選字紀錄會自動遷移。

<a id="使用說明"></a>
## ⌨️ 使用說明

- **一聲／智慧空白鍵**：輸入未標聲調且存在一聲讀音的注音時，空白鍵會變成「一聲（ˉ）」；已有聲調或無一聲讀音時，按空白鍵直接送出首選字，也能用換行或標點送出。
- **上滑數字與常用標點**：第一排注音鍵上滑可直接輸入數字 `1–0` 與 `-`；右側 `，` 與 `。` 鍵支援上滑與多方向滑動輸入 `！`、`？`、`、`、`：`、`；`、`「`、`」`、`『`、`』`、`（`、`）`、`《`、`》`、`…`。
- **同位修正與漸進選字**：同一音節內輸入聲母／介音／韻母／聲調打錯可直接改按正確符號覆寫；連打多音節時可先選前段詞彙，剩餘音節會保留在組字區接續選字。
- **繁／簡切換**：左下角 **繁**／**简** 按鍵可即時切換候選字繁簡輸出，並自動記住設定。
- **展開更多候選字**：點選候選列右側的 **⌄** 可展開多列候選詞並翻頁。
- **選字記憶**：會優先把你上次選擇的詞排到第一列第一個；可在 **虛擬鍵盤 → 特定鍵盤配置設定 → 中文（注音） (zh_TW_bopomofo)** 開關或清除紀錄。
- **密碼與數字欄位**：會自動切回英文／數字鍵盤，不影響登入與數值輸入。
- **電子紙加速小技巧**：在 KOReader **設定 → 螢幕 → 虛擬鍵盤** 關閉「**按鍵閃爍**」，打字跟手度會再更流暢。

<a id="相容性"></a>
## 📱 相容性與已測試版本

- **適用版本**：**原版 KOReader** 及 **[m-tky/koreader-tategumi](https://github.com/m-tky/koreader-tategumi)**（不需重裝 KOReader，放入外掛資料夾即可使用）。
- **已測試版本**：
  - KOReader **`v2026.07.2`**（Android 實機）
  - KOReader **`v2026.10.1`**（Android 實機）
  - KOReader **`v2026.12.x`** 與 **`m-tky/koreader-tategumi`**（自動化測試與模擬器）
- **[KOReader TW](https://github.com/aminztw/koreader-tw) 相容防呆**：已內建本注音外掛（並整合繁中直排與英數縱中橫等增強功能），重複放置時會自動偵測並略過，不會衝突或當機。
- **停用或移除**：在 **外掛管理** 關閉「注音鍵盤」或刪除 `bopomofo.koplugin/` 資料夾並重啟後，KOReader 會自動安全退回英文鍵盤，不會閃退；選字紀錄也不會遺失。

## 🧩 相關外掛與 KOReader TW

| 專案 | 做什麼用 |
| --- | --- |
| **[KOReader TW](https://github.com/aminztw/koreader-tw)** | 繁中直排版 KOReader（已內建下列全部四款外掛與台灣直排標點、安裝腳本） |
| [kaijuan.koplugin](https://github.com/aminztw/kaijuan.koplugin) | 連 Wi-Fi 搜尋、逛書架與下載合法中文電子書（寶島書庫、維基文庫、古騰堡中文書庫、公開數位圖書館與私人 OPDS） |
| [pocketdictionary.koplugin](https://github.com/aminztw/pocketdictionary.koplugin) | 在 KOReader 直接下載教育部與多語離線辭典，支援繁簡互通與 Kobo／BOOX／HyRead 原生字典 |
| [tcfontman.koplugin](https://github.com/aminztw/tcfontman.koplugin) | 連 Wi-Fi 下載並管理 15 款免費繁中、簡轉繁與注音字型 |

## 🙏 致謝與授權

- 本外掛採用 **AGPLv3** 授權（見 [`LICENSE`](LICENSE)）。
- 離線注音詞庫源自 [openvanilla/McBopomofo](https://github.com/openvanilla/McBopomofo)（`3.1.1`）、libtabe 與 [OpenCC](https://github.com/BYVoid/OpenCC)（`1.1.9`），詳細說明與授權文件見 [`BOPOMOFO_DICTIONARY_CREDITS.md`](BOPOMOFO_DICTIONARY_CREDITS.md) 與 [`licenses/`](licenses/)。
- 如需重新產生 `bopomofo_dictionary.sqlite3`，可執行：

```sh
python3 tools/build_bopomofo_dictionary.py --output bopomofo_dictionary.sqlite3
```

---

<a id="english"></a>
## 🌐 English

Fast, e-ink-friendly offline Bopomofo (Zhuyin) virtual keyboard plugin for KOReader — bundled with 170K+ Taiwanese phrases for instant offline lookup even on low-memory e-readers.

### ⭐ Key Features

- **Fully offline & lightweight**: Bundled 170K+ phrase SQLite dictionary runs smoothly even on older, low-memory e-readers.
- **E-ink optimized rendering**: Partial candidate-bar updates minimize screen flashes during typing.
- **Smart input ergonomics**: In-syllable typo correction, progressive prefix commit, smart Space, and swipe digits/punctuation.
- **Live Traditional/Simplified toggle & history**: Switch output script on the fly and persist choice history per script.
- **Automatic field fallback**: Password and numeric fields switch back to the standard English/numeric keyboard.

### 🚀 Quick Install

> [!TIP]
> **[KOReader TW](https://github.com/aminztw/koreader-tw)** already bundles this plugin and enables it as the default keyboard out of the box.

1. Download the latest zip directly: **[bopomofo.koplugin.zip](https://github.com/aminztw/bopomofo.koplugin/releases/latest/download/bopomofo.koplugin.zip)** (or browse the [Releases page](https://github.com/aminztw/bopomofo.koplugin/releases/latest); developers can also `git clone` directly as `bopomofo.koplugin`). Extract it to get the `bopomofo.koplugin/` folder.
2. Copy the extracted `bopomofo.koplugin/` folder into your KOReader `plugins/` directory:
   - **Kindle**: `koreader/plugins/bopomofo.koplugin/`
   - **Kobo**: `.adds/koreader/plugins/bopomofo.koplugin/` (enable hidden files on your computer if `.adds` is not visible)
   - **Android**: `/sdcard/koreader/plugins/bopomofo.koplugin/`
   - **PocketBook**: `system/config/koreader/plugins/bopomofo.koplugin/` (varies by device)
   - Make sure `main.lua`, `_meta.lua`, and `bopomofo_dictionary.sqlite3` sit directly inside `bopomofo.koplugin/` (avoid an extra nested folder).
3. Restart KOReader, open **Settings → Screen → Virtual keyboard → Keyboard layouts**, and check **中文（注音） (ㄅ)** (long-press to set it as the default layout).

> [!NOTE]
> **Upgrading from `zhuyin.koplugin`**: Delete the legacy `plugins/zhuyin.koplugin/` folder if present; existing keyboard settings and choice history migrate automatically.

### ⌨️ Usage

- **Smart Space / First tone**: While composing an untoned syllable with 1st-tone candidates, Space marks the 1st tone (`ˉ`); when already toned or when no 1st-tone reading exists, Space commits the top candidate directly.
- **Swipe digits & punctuation**: Swipe up on Row 1 keys for `1–0` and `-`; swipe on `，` and `。` for common fullwidth punctuation (`！`, `？`, `、`, `：`, `；`, `「`, `」`, `『`, `』`, `（`, `）`, `《`, `》`, `…`).
- **In-syllable typo correction & progressive commit**: Retype an initial, medial, final, or tone within the same syllable to replace it without backspacing; when typing multiple syllables, picking a prefix phrase commits it while keeping the remaining syllables ready for selection.
- **Traditional / Simplified toggle**: Tap **繁** / **简** to switch candidate output script in place; the preference is saved automatically.
- **Expand candidates**: Tap **⌄** on the candidate strip to expand up to 5 rows with pagination.
- **Choice history**: Previously chosen candidates are prioritized in the first row. Toggle or clear history under **Virtual keyboard → Layout-specific keyboard settings → 中文（注音） (zh_TW_bopomofo)**.
- **Password & numeric fields**: Automatically fall back to the standard English/numeric keyboard.
- **E-ink speed tip**: Turn off **Flash keyboard** under KOReader **Settings → Screen → Virtual keyboard** for noticeably snappier typing on e-ink devices.

### 📱 Compatibility & Tested Versions

- **Supported builds**: **Upstream KOReader** and **[m-tky/koreader-tategumi](https://github.com/m-tky/koreader-tategumi)** (drop-in plugin; no need to reinstall KOReader).
- **Tested versions**:
  - KOReader **`v2026.07.2`** (verified on Android device)
  - KOReader **`v2026.10.1`** (verified on Android device)
  - KOReader **`v2026.12.x`** & **`m-tky/koreader-tategumi`** (emulator & Busted test suite)
- **[KOReader TW](https://github.com/aminztw/koreader-tw) guard**: Already bundles this plugin (along with Traditional Chinese vertical reading and TCY enhancements); automatically skips patching if built-in Bopomofo (Zhuyin) support is already present.
- **Disabling or uninstalling**: Disabling the plugin in **Plugin management** or removing `bopomofo.koplugin/` and restarting safely falls back to the English keyboard without crashing.

### 🧩 Related Plugins & KOReader TW

| Project | Description |
| --- | --- |
| **[KOReader TW](https://github.com/aminztw/koreader-tw)** | Traditional Chinese vertical-reading fork (bundles all four plugins below out of the box) |
| [kaijuan.koplugin](https://github.com/aminztw/kaijuan.koplugin) | Search, browse, and download legal Chinese ebooks over Wi-Fi (epub.tw, Wikisource, Project Gutenberg, Internet Archive, and custom OPDS) |
| [pocketdictionary.koplugin](https://github.com/aminztw/pocketdictionary.koplugin) | Download MOE Chinese and multilingual offline dictionaries with S2T/T2S and Kobo/BOOX/HyRead native export |
| [tcfontman.koplugin](https://github.com/aminztw/tcfontman.koplugin) | Download and manage 15 free Traditional Chinese, S2T, and Bopomofo fonts over Wi-Fi |

### 🙏 Dictionary Credits & License

- Licensed under **AGPLv3** (see [`LICENSE`](LICENSE)).
- Offline dictionary built from [openvanilla/McBopomofo](https://github.com/openvanilla/McBopomofo) (`3.1.1`), libtabe, and [OpenCC](https://github.com/BYVoid/OpenCC) (`1.1.9`). See [`BOPOMOFO_DICTIONARY_CREDITS.md`](BOPOMOFO_DICTIONARY_CREDITS.md) and [`licenses/`](licenses/).
- Rebuild `bopomofo_dictionary.sqlite3` with `python3 tools/build_bopomofo_dictionary.py --output bopomofo_dictionary.sqlite3`.
