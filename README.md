# learning_game — 幼兒學習遊戲集（monorepo）

同一主題的多個小遊戲放在這個 repo，共用資源集中管理。

## 結構

```
learning_game/
├── index.html          入口頁（遊戲選單）
├── README.md           本檔
├── LEARNING_GAME.md    注音/字母遊戲的開發記錄
├── shared/             共用資源
│   └── sounds/         注音 F1–F37.WAV、英文字母 en/A–Z.m4a
├── phonics/            注音＋英文字母遊戲
│   └── index.html
├── math/               數學遊戲（數字認讀、點數、加法、比大小）
│   └── index.html
└── english/            英文遊戲（字母、動物、顏色、數字）
    └── index.html
```

## 怎麼跑

直接開入口頁：

```bash
open projects/learning_game/index.html
```

或用本機伺服器（平板／手機連線）：

```bash
cd /Users/agent/Ai_workspace
python3 -m http.server 8000
# 瀏覽器開 http://<電腦IP>:8000/projects/learning_game/
```

## 新增一個遊戲的慣例

1. 建立資料夾：`math/`、`english/`…（小寫、無空格）
2. 入口檔固定叫 `index.html`，資源用**相對路徑**引用共用檔：
   - 音檔：`../shared/sounds/...`
   - 樣式／JS：`../shared/...`
3. 在根目錄 `index.html` 的選單加一張卡片
4. 每個遊戲自己的說明寫在該資料夾的 `README.md`

## Git

- 分支 `main`，僅本地（無 remote）
- 共用資源改動會同時影響所有遊戲，commit 訊息請註明影響範圍
