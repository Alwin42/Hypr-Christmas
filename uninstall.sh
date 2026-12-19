#!/bin/bash

# ==========================================
# Hypr-Christmas Uninstaller (The Grinch)
# ==========================================

echo "🎃 Restoring your normal desktop..."

# Find the latest backup directory
BACKUP_DIR=$(ls -td "$HOME/.config/hypr-Christmas-backup-"* 2>/dev/null | head -1)

if [ -z "$BACKUP_DIR" ]; then
    echo "❌ No backup found! Cannot safely uninstall."
    exit 1
fi

echo "📦 Restoring from backup: $BACKUP_DIR"

# Restore Hyprland
[ -f "$BACKUP_DIR/custom.conf" ] && cp -a "$BACKUP_DIR/custom.conf" "$HOME/.config/hypr/conf/custom.conf" || rm -f "$HOME/.config/hypr/conf/custom.conf"

# Restore Waybar
[ -f "$BACKUP_DIR/config.jsonc" ] && cp -a "$BACKUP_DIR/config.jsonc" "$HOME/.config/waybar/config.jsonc"
[ -f "$BACKUP_DIR/style.css" ] && cp -a "$BACKUP_DIR/style.css" "$HOME/.config/waybar/style.css"
rm -rf "$HOME/.config/waybar/themes/christmas"

# Restore Rofi
[ -f "$BACKUP_DIR/launcher.rasi" ] && cp -a "$BACKUP_DIR/launcher.rasi" "$HOME/.config/rofi/launcher.rasi" || rm -f "$HOME/.config/rofi/launcher.rasi"

# Restore Hyprlock
[ -f "$BACKUP_DIR/hyprlock.conf" ] && cp -a "$BACKUP_DIR/hyprlock.conf" "$HOME/.config/hypr/hyprlock.conf" || rm -f "$HOME/.config/hypr/hyprlock.conf"

# Restore Kitty
[ -f "$BACKUP_DIR/kitty.conf" ] && cp -a "$BACKUP_DIR/kitty.conf" "$HOME/.config/kitty/kitty.conf" || rm -f "$HOME/.config/kitty/kitty.conf"

# Restore ML4W Settings
[ -f "$BACKUP_DIR/waybar-style.sh" ] && cp -a "$BACKUP_DIR/waybar-style.sh" "$HOME/.config/ml4w/settings/waybar-style.sh"
[ -f "$BACKUP_DIR/wallpaper.sh" ] && cp -a "$BACKUP_DIR/wallpaper.sh" "$HOME/.config/ml4w/settings/wallpaper.sh"

# Reload Waybar
echo "🔄 Reloading Waybar..."
killall waybar || true
waybar &

echo ""
echo "🎃 Your desktop is back to normal. Merry Un-Christmas!"