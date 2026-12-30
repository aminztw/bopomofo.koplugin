<div align="center">

# 離線注音鍵盤（bopomofo.koplugin）

**不用連網、不學拼音——大千注音直接住進你的閱讀器。**

內建 17 萬筆台灣常用詞庫與低閃爍局部更新，連舊款電子紙也能跟手打字；<br />
**找書、查辭典、寫筆記、即時切換繁簡，一氣呵成。**

[![Release](https://img.shields.io/github/v/release/aminztw/bopomofo.koplugin?label=Release&style=flat-square&color=2f363d)](https://github.com/aminztw/bopomofo.koplugin/releases/latest)
[![Platforms](https://img.shields.io/badge/Platforms-Kindle%20%7C%20Kobo%20%7C%20Android%20%7C%20PocketBook-586069?style=flat-square)](#快速安裝)
[![License](https://img.shields.io/badge/License-AGPL--3.0-586069?style=flat-square)](LICENSE)

[⬇️ 下載最新版](https://github.com/aminztw/bopomofo.koplugin/releases/latest/download/bopomofo.koplugin.zip) · [🚀 快速安裝](#快速安裝) · [📱 相容性](#相容性) · [🙏 致謝與授權](#致謝與授權) · [🌐 English](README.en.md)

<br />

<img src="doc/screenshots/hero.png" width="880" alt="離線注音鍵盤實機畫面：繁體大千注音、簡體即時切換與台灣全形標點符號頁" />

</div>

---

在電子紙閱讀器上寫讀書心得或搜尋書名，最怕的不是螢幕小，而是只剩英文或拼音鍵盤。**離線注音鍵盤**把台灣人最熟悉的大千注音帶進 KOReader——**全程離線、不吃網路、為低記憶體電子紙調校**，裝上就能自然打字。

## 一、離線 17 萬筆詞庫，為電子紙調校的低閃爍手感

詞庫直接打包在外掛裡，飛航模式照常選詞；輸入過程中**只局部更新候選列**，避免整張螢幕跟著閃黑。再到「設定 → 螢幕 → 虛擬鍵盤」關閉「**按鍵閃爍**」，連舊款 Kindle／Kobo 都能享有輕快跟手的敲擊體驗。

| <img src="doc/screenshots/zh-tw-zhuyin.png" width="240" alt="離線大千注音鍵盤繁體輸入實機截圖" /> |
| :---: |
| **離線大千注音鍵盤**<br />17 萬筆台灣詞庫，局部更新候選列更流暢 |

## 二、為觸控而生的效率細節：智慧空白、上滑標點、同位修正

- **智慧空白鍵**：有未標聲調的一聲讀音時自動補一聲（`ˉ`），否則直接送出首選字詞。
- **上滑即出數字與標點**：第一排上滑輸入 `1–0`、`-`；右側 `，`／`。` 滑動可輸入 `！`、`？`、`、`、`：`、`；`、`「」`、`『』`、`（）`、`《》`、`…`。
- **完整全形符號頁**：點左下角 **`符`** 一鍵切換數字與常用台灣全形標點，寫註記不再切來切去。
- **同位修正與漸進選字**：同一個音節打錯聲母、介音、韻母或聲調，直接再按一次就能覆寫，免按退格；長詞可先選前段，剩餘音節留著繼續選。

| <img src="doc/screenshots/zh-tw-zhuyin-symbols.png" width="240" alt="台灣全形標點符號鍵盤頁面實機截圖" /> |
| :---: |
| **台灣全形標點與數字符號頁**<br />點左下角 `符` 即可輸入 `「」『』《》…` |

## 三、繁簡一鍵切換、記住你的習慣，密碼欄自動讓路

讀簡體書或搜簡體書名時，點左下角 **`繁`／`简`** 就能**即時切換輸出繁簡**並記住偏好，不必另外找拼音輸入法。點右側 **`⌄`** 可展開更多候選詞；常用選字會自動記憶（可在「特定鍵盤配置設定」開關或清除）。遇到密碼欄或純數字欄，還會自動切回英文或數字鍵盤，完全不影響登入。

| <img src="doc/screenshots/zh-tw-zhuyin-simplified.png" width="240" alt="切換簡體模式輸入學校實機截圖" /> |
| :---: |
| **即時繁簡切換**<br />點左下角 `繁 → 简`，`ㄒㄩㄝˊㄒㄧㄠˋ` 直接出 `学校` |

---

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

## 🧭 KOReader TW 繁中閱讀外掛家族

| 專案 | 特色 |
| --- | --- |
| **[KOReader TW](https://github.com/aminztw/koreader-tw)** | 繁中直排、彩機優化、預載以下四支外掛 |
| **[開卷文獻庫](https://github.com/aminztw/kaijuan.koplugin)** | 連 Wi-Fi 逛台灣公開書庫與自家 OPDS，一鍵排成離線電子書 |
| **[隨身辭典](https://github.com/aminztw/pocketdictionary.koplugin)** | 教育部四部辭典、直排萌典、繁簡互通與原生書櫃同步 |
| **[繁中字型管理](https://github.com/aminztw/tcfontman.koplugin)** | 免費開源正文、簡轉繁、全字庫 Ext-B 與注音字型一鍵安裝 |
| **離線注音鍵盤**（本外掛） | 17 萬筆詞庫大千注音、低閃爍局部更新與即時繁簡切換 |

<a id="致謝與授權"></a>
## 🙏 致謝與授權

- 採用 **AGPLv3** 授權（[`LICENSE`](LICENSE)）。
- 詞庫源自 [McBopomofo](https://github.com/openvanilla/McBopomofo)（`3.1.1`）、libtabe 與 [OpenCC](https://github.com/BYVoid/OpenCC)（`1.1.9`），詳見 [`BOPOMOFO_DICTIONARY_CREDITS.md`](BOPOMOFO_DICTIONARY_CREDITS.md) 與 [`licenses/`](licenses/)。
- 重建詞庫：`python3 tools/build_bopomofo_dictionary.py --output bopomofo_dictionary.sqlite3`
