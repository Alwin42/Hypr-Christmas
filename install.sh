#!/usr/bin/env bash
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HYPR="$HOME/.config/hypr"
[ -f "$HYPR/hyprland.lua" ] || { echo "❌ Needs ML4W Lua (HyprMod)."; exit 1; }

BK="$HOME/.config/hypr-Christmas-backup-$(date +%F-%H%M%S)"
mkdir -p "$BK"; echo "📦 Backup -> $BK"
for f in conf/decoration.lua conf/animation.lua custom.lua hyprsnow.lua; do
    [ -f "$HYPR/$f" ] && cp -a "$HYPR/$f" "$BK/$(basename "$f")"
done
[ -f "$HOME/.config/kitty/kitty.conf" ] && cp -a "$HOME/.config/kitty/kitty.conf" "$BK/kitty.conf"

echo "🎨 Lua variants + borders + snow hook..."
mkdir -p "$HYPR/conf/decorations" "$HYPR/conf/animations"
cp -f "$REPO/configs/hyprland/decorations/christmas.lua" "$HYPR/conf/decorations/christmas.lua"
cp -f "$REPO/configs/hyprland/animations/christmas.lua"  "$HYPR/conf/animations/christmas.lua"
sed -i 's/local name = ".*"/local name = "christmas.lua"/' "$HYPR/conf/decoration.lua"
sed -i 's/local name = ".*"/local name = "christmas.lua"/' "$HYPR/conf/animation.lua"
cp -f "$REPO/configs/hyprland/custom.lua" "$HYPR/custom.lua"

echo "❄️ Snow preset..."
cp -f "$REPO/configs/hyprsnow/hyprsnow.lua" "$HYPR/hyprsnow.lua"

echo "🔥 Kitty + wallpapers..."
mkdir -p "$HOME/.config/kitty" "$HOME/.config/ml4w/wallpapers"
ln -sf "$REPO/configs/terminal/kitty.conf" "$HOME/.config/kitty/kitty.conf"
cp -u "$REPO/assets/wallpapers/"*.jpg "$HOME/.config/ml4w/wallpapers/" 2>/dev/null || true

hyprctl reload || true
echo "🎅 Done! Log out/in for snow autostart, or run scripts/snow-toggle.sh now."

# Launch snow immediately (the login hook only fires at compositor start)
if ! pgrep -x hyprsnow >/dev/null 2>&1; then hyprsnow >/dev/null 2>&1 & fi
