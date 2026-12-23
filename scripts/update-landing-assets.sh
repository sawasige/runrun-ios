#!/bin/bash
# ランディングページ用アセットを更新するスクリプト

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
DOCS_DIR="$PROJECT_ROOT/docs"
ASSETS_DIR="$DOCS_DIR/assets"
ASSETS_EN_DIR="$DOCS_DIR/en/assets"

mkdir -p "$ASSETS_DIR"
mkdir -p "$ASSETS_EN_DIR"

echo "Copying logo..."
cp "$PROJECT_ROOT/RunRun/Assets.xcassets/Logo.imageset/RunRun-iOS-Default-1024x1024@1x.png" "$ASSETS_DIR/logo.png"
cp "$PROJECT_ROOT/RunRun/Assets.xcassets/Logo.imageset/RunRun-iOS-Default-1024x1024@1x.png" "$ASSETS_EN_DIR/logo.png"
cp "$PROJECT_ROOT/RunRun/Assets.xcassets/Logo.imageset/RunRun-iOS-Dark-1024x1024@1x.png" "$ASSETS_DIR/logo-dark.png"
cp "$PROJECT_ROOT/RunRun/Assets.xcassets/Logo.imageset/RunRun-iOS-Dark-1024x1024@1x.png" "$ASSETS_EN_DIR/logo-dark.png"

echo "Copying Japanese screenshots..."
cp "$PROJECT_ROOT/fastlane/screenshots/ja/iPhone 17 Pro Max-01_Timeline_framed.png" "$ASSETS_DIR/screenshot1.png"
cp "$PROJECT_ROOT/fastlane/screenshots/ja/iPhone 17 Pro Max-02_Records_framed.png" "$ASSETS_DIR/screenshot2.png"
cp "$PROJECT_ROOT/fastlane/screenshots/ja/iPhone 17 Pro Max-03_MonthDetail_framed.png" "$ASSETS_DIR/screenshot3.png"
cp "$PROJECT_ROOT/fastlane/screenshots/ja/iPhone 17 Pro Max-04_RunDetail_framed.png" "$ASSETS_DIR/screenshot4.png"
cp "$PROJECT_ROOT/fastlane/screenshots/ja/iPhone 17 Pro Max-05_FullMap_framed.png" "$ASSETS_DIR/screenshot5.png"
cp "$PROJECT_ROOT/fastlane/screenshots/ja/iPhone 17 Pro Max-06_Leaderboard_framed.png" "$ASSETS_DIR/screenshot6.png"
cp "$PROJECT_ROOT/fastlane/screenshots/ja/iPhone 17 Pro Max-07_Widget1_framed.png" "$ASSETS_DIR/screenshot7.png"
cp "$PROJECT_ROOT/fastlane/screenshots/ja/iPhone 17 Pro Max-08_Widget2_framed.png" "$ASSETS_DIR/screenshot8.png"

echo "Copying English screenshots..."
cp "$PROJECT_ROOT/fastlane/screenshots/en-US/iPhone 17 Pro Max-01_Timeline_framed.png" "$ASSETS_EN_DIR/screenshot1.png"
cp "$PROJECT_ROOT/fastlane/screenshots/en-US/iPhone 17 Pro Max-02_Records_framed.png" "$ASSETS_EN_DIR/screenshot2.png"
cp "$PROJECT_ROOT/fastlane/screenshots/en-US/iPhone 17 Pro Max-03_MonthDetail_framed.png" "$ASSETS_EN_DIR/screenshot3.png"
cp "$PROJECT_ROOT/fastlane/screenshots/en-US/iPhone 17 Pro Max-04_RunDetail_framed.png" "$ASSETS_EN_DIR/screenshot4.png"
cp "$PROJECT_ROOT/fastlane/screenshots/en-US/iPhone 17 Pro Max-05_FullMap_framed.png" "$ASSETS_EN_DIR/screenshot5.png"
cp "$PROJECT_ROOT/fastlane/screenshots/en-US/iPhone 17 Pro Max-06_Leaderboard_framed.png" "$ASSETS_EN_DIR/screenshot6.png"
cp "$PROJECT_ROOT/fastlane/screenshots/en-US/iPhone 17 Pro Max-07_Widget1_framed.png" "$ASSETS_EN_DIR/screenshot7.png"
cp "$PROJECT_ROOT/fastlane/screenshots/en-US/iPhone 17 Pro Max-08_Widget2_framed.png" "$ASSETS_EN_DIR/screenshot8.png"

echo "Generating landing page images (requires ImageMagick)..."
# 機能紹介用: 素のスクショ（端末枠は CSS で付ける）
# カード用: ウィジェットギャラリーと一覧画面の一部を切り抜く
generate_landing_images() {
    local lang="$1" out="$2"
    local src="$PROJECT_ROOT/fastlane/screenshots/$lang/iPhone 17 Pro Max"
    local man="$PROJECT_ROOT/fastlane/screenshots-manual/$lang/iPhone 17 Pro Max"
    magick "$src-04_RunDetail.png" -resize 660x -strip "$out/detail-run.png"
    magick "$src-05_FullMap.png" -resize 660x -strip "$out/detail-map.png"
    magick "$src-02_Records.png" -resize 660x -strip "$out/detail-year.png"
    magick "$src-03_MonthDetail.png" -crop 1320x990+0+560 +repage -resize 800x -strip "$out/card-calendar.png"
    magick "$man-07_Widget1.png" -crop 1180x885+70+1200 +repage -resize 800x -strip "$out/card-widget.png"
    magick "$src-01_Timeline.png" -crop 1320x960+0+1650 +repage -resize 800x -strip "$out/card-friends.png"
    magick "$src-06_Leaderboard.png" -crop 1320x990+0+560 +repage -resize 800x -strip "$out/card-ranking.png"
}
generate_landing_images ja "$ASSETS_DIR"
generate_landing_images en-US "$ASSETS_EN_DIR"

echo "Done! Assets copied to $ASSETS_DIR and $ASSETS_EN_DIR"
