# koreader-zhuyin.koplugin

繁體中文注音（Bopomofo）KOReader 虛擬鍵盤外掛，提供離線詞庫、聲調篩選、選字記憶與繁／簡體即時切換。

Standalone Traditional Chinese Zhuyin (Bopomofo) virtual keyboard plugin for KOReader, featuring an offline phrase dictionary, tone filtering, choice history, and in-place Traditional/Simplified switching.

![注音鍵盤預覽](doc/screenshots/zh-tw-zhuyin.png)

---

## 相容性 / Compatibility

- **原版 KOReader** 及 **`m-tky/koreader-tategumi`**（不需重新編譯 C/C++，純 Lua 外掛即可使用）。
- **`koreader-tw`（已內建注音的版本）**：外掛會自動偵測並略過重複載入，不會衝突或當機。

---

## 安裝方式 / Installation

1. 前往 [Releases 最新版本](https://github.com/aminztw/koreader-zhuyin.koplugin/releases/latest) 下載 **`zhuyin.koplugin.zip`** 並解壓縮（會直接解出 `zhuyin.koplugin/` 資料夾；開發者也可用 `git clone` 取得原始碼）。
2. 將整個 `zhuyin.koplugin/` 資料夾複製到設備的 KOReader `plugins/` 目錄：
   - **Kindle**：`koreader/plugins/zhuyin.koplugin/`
   - **Kobo**：`.adds/koreader/plugins/zhuyin.koplugin/`
   - **Android**：`/sdcard/koreader/plugins/zhuyin.koplugin/`
   - 確認資料夾第一層直接看得到 `main.lua`、`_meta.lua` 與 `zhuyin_dictionary.sqlite3`（不要多套一層資料夾）。
3. 重新啟動 KOReader。
4. 打開任意輸入框或進入頂部選單：**⚙ 設定 → 螢幕 → 虛擬鍵盤 → 鍵盤配置**，勾選 **中文（注音） (ㄅ)**（長按可設為預設鍵盤）。

---

## 使用說明

- **一聲／空白鍵**：尚未結束輸入注音時，空白鍵會變成「一聲（ˉ）」，再按一次空白鍵或直接點候選字／標點／換行即可送出。
- **繁／簡切換**：左下角 **繁**／**简** 按鍵可即時切換候選字繁簡輸出，並自動記住設定。
- **展開更多候選字**：點選候選列右側的 **⌄** 可展開多列候選詞並翻頁。
- **選字記憶**：會優先把你上次選擇的詞排到第一列第一個；可在 **虛擬鍵盤 → 特定鍵盤配置設定 → 中文（注音）** 開關或清除紀錄。
- **密碼與數字欄位**：會自動切回英文／數字鍵盤，不影響登入與數值輸入。

---

## 停用或移除

- 在 **外掛管理** 關閉「注音鍵盤」或刪除外掛資料夾並重啟後，KOReader 會自動安全退回英文鍵盤，不會閃退；若系統中有預載字體與選字紀錄也不會遺失。

---

## 詞庫來源與授權 / Dictionary Credits & Licenses

- 本外掛採用 AGPLv3 授權（見 [LICENSE](LICENSE)）。
- 離線注音詞庫源自 [openvanilla/McBopomofo](https://github.com/openvanilla/McBopomofo)（`3.1.1`）、libtabe 與 [OpenCC](https://github.com/BYVoid/OpenCC)（`1.1.9`），詳細說明與授權文件見 [ZHUYIN_DICTIONARY_CREDITS.md](ZHUYIN_DICTIONARY_CREDITS.md) 與 [licenses/](licenses/)。
- 如需重新產生 `zhuyin_dictionary.sqlite3`，可執行：

```sh
python3 tools/build_zhuyin_dictionary.py --output zhuyin_dictionary.sqlite3
```
