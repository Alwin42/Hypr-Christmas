#!/usr/bin/env bash
set -euo pipefail
HYPR="$HOME/.config/hypr"
BK="$(ls -td "$HOME/.config/hypr-Christmas-backup-"* 2>/dev/null | tail -1)"
[ -n "$BK" ] || { echo "❌ No backup found."; exit 1; }
echo "📦 Restoring from $BK"
rm -f "$HYPR/conf/decorations/christmas.lua" "$HYPR/conf/animations/christmas.lua"
if [ -f "$BK/decoration.lua" ]; then cp -a "$BK/decoration.lua" "$HYPR/conf/decoration.lua"
else sed -i 's/local name = ".*"/local name = "default.lua"/' "$HYPR/conf/decoration.lua"; fi
if [ -f "$BK/animation.lua" ]; then cp -a "$BK/animation.lua" "$HYPR/conf/animation.lua"
else sed -i 's/local name = ".*"/local name = "animations-dynamic.lua"/' "$HYPR/conf/animation.lua"; fi
if [ -f "$BK/custom.lua" ]; then cp -a "$BK/custom.lua" "$HYPR/custom.lua"; else rm -f "$HYPR/custom.lua"; fi
if [ -f "$BK/hyprsnow.lua" ]; then cp -a "$BK/hyprsnow.lua" "$HYPR/hyprsnow.lua"; else rm -f "$HYPR/hyprsnow.lua"; fi
if [ -f "$BK/kitty.conf" ]; then mkdir -p "$HOME/.config/kitty"; cp -a "$BK/kitty.conf" "$HOME/.config/kitty/kitty.conf"
else rm -f "$HOME/.config/kitty/kitty.conf"; fi
pkill -x hyprsnow 2>/dev/null || true
hyprctl reload || true
echo "🎃 Reverted."
