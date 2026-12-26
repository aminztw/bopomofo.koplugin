<div align="center">

# bopomofo.koplugin — 離線注音鍵盤

免連網的大千注音鍵盤，內建 17 萬筆台灣詞庫，舊款電子紙閱讀器也能流暢打字切繁簡。

[![Release](https://img.shields.io/github/v/release/aminztw/bopomofo.koplugin?label=Release&style=flat-square&color=2f363d)](https://github.com/aminztw/bopomofo.koplugin/releases/latest)
[![Platforms](https://img.shields.io/badge/Platforms-Kindle%20%7C%20Kobo%20%7C%20Android%20%7C%20PocketBook-586069?style=flat-square)](#快速安裝)
[![License](https://img.shields.io/badge/License-AGPL--3.0-586069?style=flat-square)](LICENSE)

[⬇️ 下載最新版](https://github.com/aminztw/bopomofo.koplugin/releases/latest/download/bopomofo.koplugin.zip) · [🚀 快速安裝](#快速安裝) · [⭐ 特色與操作](#特色與操作) · [📱 相容性](#相容性) · [🌐 English](README.en.md)

</div>

---

| <img src="doc/screenshots/zh-tw-zhuyin.png" width="280" alt="離線注音鍵盤實機截圖" /> |
| :---: |
| **離線大千注音鍵盤**<br />免連網查 17 萬筆詞庫，局部更新候選列減少閃爍 |

<a id="特色與操作"></a>
## ⭐ 特色與操作

- **離線順暢＋低閃爍**：內建 17 萬筆詞庫，打字只局部更新候選列；關閉「**按鍵閃爍**」（設定 → 螢幕 → 虛擬鍵盤）更跟手。
- **智慧空白鍵**：有未標聲調的一聲讀音時標一聲（`ˉ`），否則直接送出首選字。
- **上滑數字與標點**：第一排上滑輸入 `1–0`、`-`；右側 `，`／`。` 滑動可輸入 `！`、`？`、`、`、`：`、`；`、`「」`、`『』`、`（）`、`《》`、`…`。
- **同位修正與漸進選字**：同音節打錯聲韻調可直接覆寫，免退格；長詞可先選前段，剩餘音節留著續選。
- **繁簡切換＋選字記憶**：點左下角 **繁**／**简** 即時切換並記住偏好，點 **⌄** 展開更多候選；選字記憶可在「特定鍵盤配置設定」開關或清除。
- **密碼／數字欄自動切換**：自動切回英文或數字鍵盤，不影響登入。

<a id="快速安裝"></a>
## 🚀 快速安裝

> [!TIP]
> **[KOReader TW](https://github.com/aminztw/koreader-tw)** 已內建並設為預設鍵盤，免另外安裝。

1. 下載 **[bopomofo.koplugin.zip](https://github.com/aminztw/bopomofo.koplugin/releases/latest/download/bopomofo.koplugin.zip)**（或至 [Releases](https://github.com/aminztw/bopomofo.koplugin/releases/latest) 下載／`git clone`）並解壓縮。
2. 將 `bopomofo.koplugin/` 複製到對應位置（第一層須直接看到 `main.lua`、`_meta.lua`、`bopomofo_dictionary.sqlite3`）：

   | 裝置 | 路徑 |
   | --- | --- |
   | **Kindle** | `koreader/plugins/bopomofo.koplugin/` |
   | **Kobo** | `.adds/koreader/plugins/bopomofo.koplugin/`（須顯示隱藏檔案） |
   | **Android** | `/sdcard/koreader/plugins/bopomofo.koplugin/` |
   | **PocketBook** | `system/config/koreader/plugins/bopomofo.koplugin/`（視機型而定） |

3. 重新啟動 KOReader，到 **設定 → 螢幕 → 虛擬鍵盤 → 鍵盤配置** 勾選 **中文（注音） (ㄅ)**（長按設為預設）。

> [!NOTE]
> **從舊版 `zhuyin.koplugin` 升級**：請先刪除 `plugins/zhuyin.koplugin/`，原有設定與選字紀錄會自動遷移。

<a id="相容性"></a>
## 📱 相容性

- 支援 **原版 KOReader**（已測 `v2026.07.2`、`v2026.10.1`、`v2026.12.x`）與 **[m-tky/koreader-tategumi](https://github.com/m-tky/koreader-tategumi)**；重複裝進 **KOReader TW** 會自動略過不衝突。
- 停用或刪除資料夾重啟後會安全退回英文鍵盤，選字紀錄不會遺失。

## 🧩 相關外掛與 KOReader TW

| 專案 | 簡介 |
| --- | --- |
| **[KOReader TW](https://github.com/aminztw/koreader-tw)** | 繁中直排版 KOReader（已內建下列全部四款外掛） |
| [kaijuan.koplugin](https://github.com/aminztw/kaijuan.koplugin) | 連 Wi-Fi 搜尋、逛書架與下載合法中文電子書 |
| [pocketdictionary.koplugin](https://github.com/aminztw/pocketdictionary.koplugin) | 離線教育部與多語辭典，支援 Kobo／BOOX／HyRead 原生字典 |
| [tcfontman.koplugin](https://github.com/aminztw/tcfontman.koplugin) | 連 Wi-Fi 下載 15 款繁中、簡轉繁與注音字型 |

## 🙏 致謝與授權

- 採用 **AGPLv3** 授權（[`LICENSE`](LICENSE)）。
- 詞庫源自 [McBopomofo](https://github.com/openvanilla/McBopomofo)（`3.1.1`）、libtabe 與 [OpenCC](https://github.com/BYVoid/OpenCC)（`1.1.9`），詳見 [`BOPOMOFO_DICTIONARY_CREDITS.md`](BOPOMOFO_DICTIONARY_CREDITS.md) 與 [`licenses/`](licenses/)。
- 重建詞庫：`python3 tools/build_bopomofo_dictionary.py --output bopomofo_dictionary.sqlite3`
