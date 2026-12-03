# 幼兒學習樂園開發計畫

這是專為幼兒設計的互動式學習網頁（注音、英文字母、日常生活詞彙練習）。

## 專案現況 (已完成)

| 模組 | 狀態 | 說明 |
|------|------|------|
| ㄅㄆㄇ 注音 | ✅ | 37 個注音符號，對應 F1.WAV–F37.WAV |
| ABC 字母發音 | ✅ | A-Z，對應 `sounds/en/A.m4a`–`Z.m4a` |
| 日常生活練習 (中) | ✅ | 37 個詞彙，按注音順序排列，中文左/英文右，目標注音標紅 |
| 英文日常生活 (英) | ✅ | 26 個 A-Z 新詞彙，英文左/中文右，英文單字首字母標紅 |
| 數學小樂園 | ✅ | 數字認讀、點數配對、加法、比大小（math/index.html） |
| 英文小樂園 | ✅ | 字母發音、動物、顏色、數字（english/index.html） |
| 聲調符號 | ✅ | 藍色按鈕，不可點擊，無聲音 |
| 返回導航 | ✅ | `lastMenu` 記憶上一個選單 |
| 響應式自適應 | ✅ | 手機 iPhone / 平板 iPad mini 全螢幕自適應 |
| 部署 | ✅ | GitHub Pages (Public) |

---

## 1. 快速開始 (如何執行)

### 本機直接開啟
1. 找到 `projects/learning_game/phonics/index.html`
2. 直接雙擊即可用瀏覽器打開
3. **注意**：`index.html` 與 `sounds/` 資料夾必須在同一目錄，否則語音無法播放

### 透過終端機開啟 (Mac)
```bash
open projects/learning_game/index.html   # 從 Ai_workspace 根目錄（入口頁）
```

### 架設區域網路伺服器 (讓平板/手機連線)
在終端機進入專案目錄並執行：
```bash
python3 -m http.server 8000
```
接著在同一 Wi-Fi 下的裝置瀏覽器輸入 `http://<您的電腦IP>:8000/projects/learning_game/`（需在 `/Users/agent/Ai_workspace` 下啟動 server）。

---

## 2. 檔案結構

```
projects/learning_game/
├── index.html              # 入口頁（遊戲選單）
├── README.md               # 專案說明
├── LEARNING_GAME.md        # 本檔（注音遊戲開發記錄）
├── shared/
│   └── sounds/
│       ├── F1.WAV ~ F37.WAV    # 注音發音 (37 個)
│       └── en/
│           ├── A.m4a ~ Z.m4a   # 英文字母發音 (26 個)
├── phonics/
│   └── index.html          # 注音＋字母遊戲（單一 HTML，含 CSS/JS）
├── math/
│   └── index.html          # 數學遊戲（數字認讀、點數、加法、比大小）
└── english/
    └── index.html          # 英文遊戲（字母、動物、顏色、數字）
```

---

## 3. 核心設計規則

### 3.1 兩種日常生活練習模式

| 模組 | 排序 | 佈局 | 紅色標記 |
|------|------|------|----------|
| 日常生活練習 (中) | 按注音順序 (37 項) | 中文區塊左 / 英文區塊右 | 目標注音符號標紅 |
| 英文日常生活 (英) | 按 A-Z 順序 (26 項) | 英文區塊左 / 中文區塊右 | 英文單字首字母標紅 |

### 3.2 聲調符號
- 藍色按鈕，`cursor: default`，`onclick = null`
- 不發聲，不可點擊

### 3.3 返回導航
- 進入詞彙詳情頁時，`lastMenu` 被設為當前選單 ID (`daily-menu` 或 `en-daily-menu`)
- 點擊「🔙 回上頁」會呼叫 `goBack()` → `showPage(lastMenu)`

### 3.4 語音播放
- 優先使用 `<Audio>` 播放 `sounds/` 內的本地音檔
- 若無本地音檔， fallback 使用 `SpeechSynthesisUtterance` (TTS)
- 中文用 `zh-TW`，英文用 `en-US`

---

## 4. 部署 (GitHub Pages)

目前已部署到 GitHub Pages，網址格式：
```
https://您的使用者名稱.github.io/learning-game/
```

### 更新部署步驟
1. 修改 `projects/learning_game/phonics/index.html`
2. 到 GitHub Repository 頁面 → **Add file** → **Upload files**
3. 將 `index.html` 上傳到 Repository **根目錄**
4. Commit message 例如 `update: 響應式手機版面`
5. GitHub Pages 自動重新部署 (約 1–2 分鐘)

### iOS / iPadOS 使用
1. Safari 開啟 GitHub Pages 網址
2. 點擊分享圖示 → **「加入主畫面」**
3. 從主畫面圖示即可直接開啟

---

## 5. 響應式斷點

| 裝置 | 寬度 | 調整內容 |
|------|------|----------|
| 手機 | ≤ 600px | `padding` 縮小、按鈕字體縮小、網格改為 3 欄、詞彙詳情頁改為上下堆疊 |
| iPad mini / 中型平板 | 601–1024px | 稍微縮小內距與按鈕尺寸 |
| 桌面 | > 1024px | 預設佈局 |

---

## 6. 主要 JS 函數

| 函數 | 用途 |
|------|------|
| `showPage(id)` | 切換頁面 (隱藏所有，顯示指定 id) |
| `loadCombinedItem(id, menuId, dataArray)` | 載入詞彙詳情頁，設定 `lastMenu`、動態重建佈局 |
| `goBack()` | 回到上一個選單 (`showPage(lastMenu)`) |
| `playSound(file)` | 播放 `sounds/` 內的音檔 |
| `speakZh(char)` / `speakZhWord(word)` | 中文語音 (本地音檔優先，TTS 備援) |
| `speakEn(text)` | 英文語音 (TTS) |

---

## 7. 如何修改

編輯 `projects/learning_game/phonics/index.html`，儲存後：
- **本機**：直接重新整理瀏覽器頁面 (`Ctrl+F5`)
- **線上**：上傳到 GitHub，等待 GitHub Pages 自動重新部署

---

## 8. 開發紀錄 (已完成)

- 移除重複 `<script>` 標籤
- 修正 ID 不一致 (`en-menu` vs `en-daily-menu`)
- 修正返回導航 (引入 `lastMenu`)
- 建立獨立 `enDailyItems` 陣列 (26 個 A-Z 詞彙)
- 實作兩種練習模式的不同佈局與紅色標記邏輯
- 聲調符號分離為藍色不可點擊按鈕
- 加入響應式 viewport 與媒體查詢 (手機/平板自適應)
- 部署至 GitHub Pages (Public)
- 音檔從根目錄 `sounds/` 搬移至 `shared/sounds/`，phonics 更新相對路徑
- 新增 `math/index.html`：數字認讀、點數配對、加法、比大小（TTS 中文發音）
- 新增 `english/index.html`：字母發音（本地音檔）、動物、顏色、數字（TTS 英文發音）
- 入口頁 `index.html`：數學/英文卡片改為可點擊連結