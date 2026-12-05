#!/bin/bash
#
# download_photos.sh
# 從 Unsplash / Pixabay 下載英文遊戲動物真實照片
#
# 用法：
#   ./download_photos.sh
#
# 依賴：curl, python3
#

set -euo pipefail

# --- 設定 ---
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_FILE="$PROJECT_DIR/.env"
IMAGES_DIR="$PROJECT_DIR/english/images"

ANIMALS=(dog cat elephant panda lion fish monkey pig horse bird)

# --- 載入 .env ---
if [[ ! -f "$ENV_FILE" ]]; then
  echo "❌ 找不到 $ENV_FILE，請先建立並填入 API Key"
  exit 1
fi

# 讀取 .env 中的變數（不 export，避免污染環境）
set -a
source "$ENV_FILE"
set +a

if [[ -z "${UNSPLASH_ACCESS_KEY:-}" ]] || [[ -z "${PIXABAY_API_KEY:-}" ]]; then
  echo "❌ .env 中缺少 UNSPLASH_ACCESS_KEY 或 PIXABAY_API_KEY"
  exit 1
fi

mkdir -p "$IMAGES_DIR"

# --- 下載單張照片 ---
download_one() {
  local animal="$1"
  local out_path="$IMAGES_DIR/${animal}.jpg"

  # 優先使用 Pixabay
  local url
  url=$(curl -s "https://pixabay.com/api/?key=${PIXABAY_API_KEY}&q=${animal}&image_type=photo&per_page=3&safesearch=true" \
    | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['hits'][0]['webformatURL'])" 2>/dev/null || true)

  if [[ -z "${url:-}" ]]; then
    echo "  ⚠️  Pixabay 找不到 $animal，嘗試 Unsplash..."
    url=$(curl -s "https://api.unsplash.com/search/photos?query=${animal}&per_page=1&client_id=${UNSPLASH_ACCESS_KEY}" \
      | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['results'][0]['urls']['regular'])" 2>/dev/null || true)
  fi

  if [[ -z "${url:-}" ]]; then
    echo "  ❌ $animal 下載失敗（兩個 API 都無結果）"
    return 1
  fi

  curl -sL -o "$out_path" "$url"
  local size
  size=$(stat -f%z "$out_path" 2>/dev/null || stat -c%s "$out_path")
  echo "  ✅ $animal → $(stat -f%z "$out_path" 2>/dev/null || stat -c%s "$out_path") bytes"
}

echo "📥 開始下載動物照片到 $IMAGES_DIR"
echo ""

for animal in "${ANIMALS[@]}"; do
  download_one "$animal"
done

echo ""
echo "🎉 完成！照片已儲存在 $IMAGES_DIR"
