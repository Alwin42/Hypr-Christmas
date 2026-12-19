#!/bin/bash

# ==========================================
# Hypr-Christmas Installer (One-Click Magic)
# ==========================================

echo "🎄 Welcome to the Hypr-Christmas Installer! 🎄"
echo "Setting up your festive desktop..."

# 1. Dependency & Directory Checks
if [ ! -d "$HOME/.config/ml4w" ]; then
    echo "❌ ML4W directory not found. Please ensure ML4W is installed."
    exit 1
fi

# 2. Create a Timestamped Backup
BACKUP_DIR="$HOME/.config/hypr-Christmas-backup-$(date +%F-%H%M)"
echo "📦 Creating backup of your current configs in: $BACKUP_DIR"
mkdir -p "$BACKUP_DIR"

# Backup critical files if they exist
[ -f "$HOME/.config/hypr/conf/custom.conf" ] && cp -a "$HOME/.config/hypr/conf/custom.conf" "$BACKUP_DIR/"
[ -f "$HOME/.config/waybar/config.jsonc" ] && cp -a "$HOME/.config/waybar/config.jsonc" "$BACKUP_DIR/"
[ -f "$HOME/.config/waybar/style.css" ] && cp -a "$HOME/.config/waybar/style.css" "$BACKUP_DIR/"
[ -f "$HOME/.config/rofi/launcher.rasi" ] && cp -a "$HOME/.config/rofi/launcher.rasi" "$BACKUP_DIR/"
[ -f "$HOME/.config/hypr/hyprlock.conf" ] && cp -a "$HOME/.config/hypr/hyprlock.conf" "$BACKUP_DIR/"
[ -f "$HOME/.config/kitty/kitty.conf" ] && cp -a "$HOME/.config/kitty/kitty.conf" "$BACKUP_DIR/"

# Backup ML4W Settings
[ -f "$HOME/.config/ml4w/settings/waybar-style.sh" ] && cp -a "$HOME/.config/ml4w/settings/waybar-style.sh" "$BACKUP_DIR/"
[ -f "$HOME/.config/ml4w/settings/wallpaper.sh" ] && cp -a "$HOME/.config/ml4w/settings/wallpaper.sh" "$BACKUP_DIR/"

# 3. Define Repo Path (Assumes script is run from inside the repo folder)
REPO_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# 4. Symlink Hyprland Config
echo "🎨 Applying Hyprland Christmas colors & animations..."
mkdir -p "$HOME/.config/hypr/conf"
ln -sf "$REPO_DIR/configs/hyprland/christmas.conf" "$HOME/.config/hypr/conf/custom.conf"

# 5. Integrate Waybar with ML4W
echo "✨ Setting up Waybar Floating Pill..."
mkdir -p "$HOME/.config/waybar/themes/christmas"
ln -sf "$REPO_DIR/configs/waybar/config.jsonc" "$HOME/.config/waybar/themes/christmas/config.jsonc"
ln -sf "$REPO_DIR/configs/waybar/style.css" "$HOME/.config/waybar/themes/christmas/style.css"
# Tell ML4W to use our theme
echo "christmas" > "$HOME/.config/ml4w/settings/waybar-style.sh"

# 6. Symlink Rofi
echo "🔍 Setting up Rofi Frosted Sidebar..."
mkdir -p "$HOME/.config/rofi"
ln -sf "$REPO_DIR/configs/rofi/launcher.rasi" "$HOME/.config/rofi/launcher.rasi"

# 7. Symlink Hyprlock
echo "🔒 Setting up Snowy Night Lock Screen..."
ln -sf "$REPO_DIR/configs/hyprlock/hyprlock.conf" "$HOME/.config/hypr/hyprlock.conf"

# 8. Symlink Kitty Terminal
echo "🔥 Setting up Bark & Ember Terminal..."
mkdir -p "$HOME/.config/kitty"
ln -sf "$REPO_DIR/configs/terminal/kitty.conf" "$HOME/.config/kitty/kitty.conf"

# 9. Install Wallpapers & Update ML4W
echo "🖼️  Installing Christmas Wallpapers..."
mkdir -p "$HOME/.config/ml4w/wallpapers"
cp -u "$REPO_DIR/assets/wallpapers/"*.jpg "$HOME/.config/ml4w/wallpapers/"
# Set the primary wallpaper in ML4W settings
echo "$HOME/.config/ml4w/wallpapers/xmas-wallpaper1.jpg" > "$HOME/.config/ml4w/settings/wallpaper.sh"

# 10. Reload Waybar and Hyprland (Optional but recommended)
echo "🔄 Reloading Waybar..."
killall waybar || true
waybar &

echo ""
echo "🎅 Ho Ho Ho! Installation complete! 🎅"
echo "Your desktop is now fully decorated for Christmas."
echo "If you want to revert to your old setup, simply run ./uninstall.sh"