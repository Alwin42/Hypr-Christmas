# 🎄 Hypr-Christmas

A vube-coded festive, fully integrated Christmas theme for **Hyprland** and **ML4W (My Linux For Work)**. This dotfile configuration transforms your Linux desktop into a cozy, modern winter wonderland using the "Vibrant Nature" color palette.

![Hypr-Christmas Desktop](Snapshots/Desktop-view.png)

---

## ✨ Features

- **Lua-Native ML4W Integration:** Built specifically for ML4W's HyprMod (Lua) architecture — no config conflicts, no overrides.
- **Modern & Frosty Aesthetics:** Thin Candy Red/Pine Green borders, heavy rounding, and a soft icy drop-shadow.
- **Jelly Animations:** Playful, bouncy window animations that make the desktop feel alive.

- **Snowy Night Lockscreen:** An elegant Hyprlock setup with a large clock and a frosted glass password prompt.
- **Bark & Ember Terminal:** A cozy, high-contrast Kitty terminal theme designed for long coding sessions.
- **Let It Snow:** A tuned `hyprsnow` preset with window collision, cursor interaction, and a laptop-friendly 30 FPS mode.
- **Safe Install/Uninstall:** Automatic backups and a clean revert system included.

---

## 🖼️ Component Screenshots
![Hypr-Christmas Desktop](Snapshots/browserview.png)

![Hypr-Christmas Desktop](Snapshots/Desktop-view.png)

![Hypr-Christmas Desktop](Snapshots/terminal-view.png)
---

## 📦 Dependencies

Ensure you have the following installed on your Arch/ML4W system before installing:

- `hyprland` (ML4W HyprMod/Lua build)
- `rofi` (or `rofi-wayland`)
- `kitty`
- `hyprlock`
- `hyprsnow` (standalone binary)
- `ml4w-dotfiles`
- **Fonts:** A Nerd Font (e.g., `ttf-jetbrains-mono-nerd`) + `noto-fonts-emoji` for emoji icons.

## 📦 Prerequisites

This theme is specifically designed for **ML4W (My Linux For Work)** dotfiles using the modern **HyprMod (Lua)** architecture. It will *not* work on standard `.conf` based Hyprland setups. 

Ensure you have the following installed on your Arch/ML4W system:

- **Core:** `hyprland` (ML4W Lua build), `ml4w-dotfiles`
- **Components:** `rofi` (or `rofi-wayland`), `kitty`, `hyprlock`
- **Snow Daemon:** `hyprsnow` (must be available in your `$PATH`)
- **Fonts:** A Nerd Font (e.g., `ttf-jetbrains-mono-nerd`) and an emoji font (`noto-fonts-emoji`) for UI icons.

---

## 🚀 Installation

The installer is designed to be safe and non-destructive. It creates a complete, timestamped backup of your current configs before touching a single file.

**1. Clone the repository**

    git clone https://github.com/YOUR_USERNAME/Hypr-Christmas.git
    cd Hypr-Christmas

**2. Make the scripts executable**

    chmod +x install.sh uninstall.sh scripts/snow-toggle.sh

**3. Run the installer**

    ./install.sh

**What happens under the hood:**
- 📁 **Backup:** Creates `~/.config/hypr-Christmas-backup-<timestamp>/` containing your original ML4W files.
- 🎨 **Lua Variants:** Drops `christmas.lua` into `conf/decorations/` and `conf/animations/`.
- 🔀 **Loaders:** Uses `sed` to safely point ML4W's native `load_variant` functions to the new Christmas files.
- 🖼️ **Borders & Overrides:** Writes a `custom.lua` file that is loaded *last* by ML4W, ensuring the Candy Red/Pine Green borders safely override HyprMod's defaults.
- ❄️ **Snow:** Copies the tuned `hyprsnow.lua` preset and immediately starts the snow daemon (no logout required).
- 🔥 **Terminal:** Symlinks the Bark & Ember Kitty theme.

*(Note: Waybar is intentionally left as the ML4W default to prevent conflicts with the ML4W Settings app.)*

---

## 🎃 Uninstallation

If the holidays are over, or if you just want to test different themes, you can revert your system to its exact pre-Christmas state with one command.

    ./uninstall.sh

**What happens under the hood:**
- 🕵️ **Smart Revert:** Finds the **oldest** backup created by the installer (your true pristine ML4W state) and ignores intermediate backups.
- 🗑️ **Cleanup:** Deletes the Christmas Lua variants from your `conf/` folders.
- 🔄 **Restore:** Restores your original `decoration.lua`, `animation.lua`, `custom.lua`, and `kitty.conf` files.
- 🛑 **Stop Snow:** Gracefully kills the `hyprsnow` background process.
- ⚡ **Reload:** Runs `hyprctl reload` so the changes take effect immediately without needing to log out.

### 🆘 Manual Emergency Revert
If for any reason the script fails or you want to manually roll back, your backups are safely stored here:

    ls -d ~/.config/hypr-Christmas-backup-*
    # Copy the files from the oldest backup folder back into ~/.config/hypr/