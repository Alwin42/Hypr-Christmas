#!/usr/bin/env bash
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HYPR="$HOME/.config/hypr"

[ -f "$HYPR/hyprland.lua" ] || { echo "❌ Needs an ML4W Lua (HyprMod) setup."; exit 1; }

BK="$HOME/.config/hypr-Christmas-backup-$(date +%F-%H%M%S)"
mkdir -p "$BK"
echo "📦 Backup -> $BK"
for f in conf/decoration.lua conf/animation.lua custom.lua; do
    [ -f "$HYPR/$f" ] && cp -a "$HYPR/$f" "$BK/$(basename "$f")"
done
[ -f "$HOME/.config/kitty/kitty.conf" ] && cp -a "$HOME/.config/kitty/kitty.conf" "$BK/kitty.conf"

echo "🎨 Installing Lua variants..."
mkdir -p "$HYPR/conf/decorations" "$HYPR/conf/animations"
cp -f "$REPO/configs/hyprland/decorations/christmas.lua" "$HYPR/conf/decorations/christmas.lua"
cp -f "$REPO/configs/hyprland/animations/christmas.lua"  "$HYPR/conf/animations/christmas.lua"

echo "🔀 Pointing loaders at Christmas..."
sed -i 's/local name = ".*"/local name = "christmas.lua"/' "$HYPR/conf/decoration.lua"
sed -i 's/local name = ".*"/local name = "christmas.lua"/' "$HYPR/conf/animation.lua"

echo "🎄 Border override..."
cp -f "$REPO/configs/hyprland/custom.lua" "$HYPR/custom.lua"

echo "🔥 Kitty + wallpapers..."
mkdir -p "$HOME/.config/kitty" "$HOME/.config/ml4w/wallpapers"
ln -sf "$REPO/configs/terminal/kitty.conf" "$HOME/.config/kitty/kitty.conf"
cp -u "$REPO/assets/wallpapers/"*.jpg "$HOME/.config/ml4w/wallpapers/" 2>/dev/null || true

hyprctl reload || true
echo "🎅 Done! Red/green borders + jelly bounce active."
