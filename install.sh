#!/bin/bash

# ==========================================
# Hypr-Christmas Installer (Lua / HyprMod Compatible)
# ==========================================

echo "🎄 Welcome to the Hypr-Christmas Installer! 🎄"
echo "Setting up your festive desktop (Lua Mode)..."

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
[ -f "$HOME/.config/hypr/custom.lua" ] && cp -a "$HOME/.config/hypr/custom.lua" "$BACKUP_DIR/"
[ -f "$HOME/.config/hypr/hyprlock.conf" ] && cp -a "$HOME/.config/hypr/hyprlock.conf" "$BACKUP_DIR/"
[ -f "$HOME/.config/rofi/launcher.rasi" ] && cp -a "$HOME/.config/rofi/launcher.rasi" "$BACKUP_DIR/"
[ -f "$HOME/.config/kitty/kitty.conf" ] && cp -a "$HOME/.config/kitty/kitty.conf" "$BACKUP_DIR/"

# 3. Define Repo Path
REPO_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# 4. Generate the Lua Config (The Magic Fix!)
echo "🎨 Applying Hyprland Christmas colors & animations via Lua..."
cat << 'EOF' > "$HOME/.config/hypr/custom.lua"
-- ==========================================
-- Hypr-Christmas Theme Configuration (Lua)
-- ==========================================

-- Color Palette (Vibrant Nature)
hyprland.config.set("general:col.active_border", "0xda2c38")
hyprland.config.set("general:col.inactive_border", "0x226f54")

-- Modern & Frosty Decorations
hyprland.config.set("decoration:rounding", "12")
hyprland.config.set("decoration:border:size", "2")
hyprland.config.set("decoration:shadow:enabled", "true")
hyprland.config.set("decoration:shadow:range", "15")
hyprland.config.set("decoration:shadow:render_power", "3")
hyprland.config.set("decoration:shadow:color", "rgba(f4f0bb40)")
hyprland.config.set("decoration:shadow:offset", "0 5")
hyprland.config.set("decoration:blur:enabled", "true")
hyprland.config.set("decoration:blur:size", "5")
hyprland.config.set("decoration:blur:passes", "2")
hyprland.config.set("decoration:blur:new_optimizations", "true")
hyprland.config.set("decoration:blur:vibrancy", "0.15")
hyprland.config.set("decoration:active_opacity", "1.0")
hyprland.config.set("decoration:inactive_opacity", "0.92")

-- Jelly / Bouncy Animations
hyprland.config.set("animations:bezier", "xmasJelly, 0.34, 1.4, 0.64, 1.0")
hyprland.config.set("animations:bezier", "xmasSmooth, 0.25, 0.1, 0.25, 1.0")
hyprland.config.set("animations:animation", "windows, 1, 5, xmasJelly, popin 80%")
hyprland.config.set("animations:animation", "windowsIn, 1, 5, xmasJelly, popin 80%")
hyprland.config.set("animations:animation", "windowsOut, 1, 4, xmasSmooth, popin 80%")
hyprland.config.set("animations:animation", "windowsMove, 1, 4, xmasSmooth, slide")
hyprland.config.set("animations:animation", "fade, 1, 5, xmasSmooth")
hyprland.config.set("animations:animation", "workspaces, 1, 5, xmasJelly, slidefadevert 20%")
EOF

# 5. Symlink Rofi (ML4W Native Way)
echo "🔍 Setting up Rofi Frosted Sidebar..."
mkdir -p "$HOME/.config/ml4w/rofi"
ln -sf "$REPO_DIR/configs/rofi/launcher.rasi" "$HOME/.config/ml4w/rofi/launcher.rasi"
ln -sf "$REPO_DIR/configs/rofi/launcher.rasi" "$HOME/.config/rofi/launcher.rasi"

# 6. Symlink Hyprlock
echo "🔒 Setting up Snowy Night Lock Screen..."
ln -sf "$REPO_DIR/configs/hyprlock/hyprlock.conf" "$HOME/.config/hypr/hyprlock.conf"

# 7. Symlink Kitty Terminal
echo "🔥 Setting up Bark & Ember Terminal..."
mkdir -p "$HOME/.config/kitty"
ln -sf "$REPO_DIR/configs/terminal/kitty.conf" "$HOME/.config/kitty/kitty.conf"

# 8. Install Wallpapers
echo "🖼️  Installing Christmas Wallpapers..."
mkdir -p "$HOME/.config/ml4w/wallpapers"
cp -u "$REPO_DIR/assets/wallpapers/"*.jpg "$HOME/.config/ml4w/wallpapers/"

echo ""
echo "🎅 Ho Ho Ho! Installation complete! 🎅"
echo "Please press SUPER + SHIFT + R (or your reload shortcut) to see the magic!"