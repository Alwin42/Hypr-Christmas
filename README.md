# 🎄 Hypr-Christmas

A festive, fully integrated Christmas theme for **Hyprland** and **ML4W (My Linux For Work)**. This dotfile configuration transforms your Linux desktop into a cozy, modern winter wonderland using the "Vibrant Nature" color palette.

![Hypr-Christmas Desktop](assets/screenshots/desktop.png)

---

## ✨ Features

- **Modern & Frosty Aesthetics:** Thin borders, heavy rounding, and a soft icy drop-shadow.
- **Jelly Animations:** Playful, bouncy window animations that make the desktop feel alive.
- **Floating Pill Waybar:** A detached, frosted-glass status bar with custom festive workspace icons (🎄, 🎁, ❄).
- **Frosted Sidebar Launcher:** A sleek, semi-transparent Rofi app launcher that slides in from the left.
- **Snowy Night Lockscreen:** An elegant Hyprlock setup with a large clock and a frosted glass password prompt.
- **Bark & Ember Terminal:** A cozy, high-contrast Kitty terminal theme designed for long coding sessions.
- **ML4W Native Integration:** Safely integrates with ML4W's internal settings without breaking future updates.
- **One-Click Install/Uninstall:** Safe backup and restore system included.

---

## 🖼️ Component Screenshots

| Waybar (Floating Pill) | Rofi (Frosted Sidebar) | Hyprlock (Snowy Night) |
| :---: | :---: | :---: |
| ![Waybar](assets/screenshots/waybar.png) | ![Rofi](assets/screenshots/rofi.png) | ![Hyprlock](assets/screenshots/hyprlock.png) |

| Kitty Terminal | Desktop Overview |
| :---: | :---: |
| ![Terminal](assets/screenshots/terminal.png) | ![Overview](assets/screenshots/overview.png) |

---

## 📦 Dependencies

Ensure you have the following installed on your Arch/ML4W system before installing:

- `hyprland` (v0.40.0+)
- `waybar`
- `rofi` (or `rofi-wayland`)
- `kitty`
- `hyprlock`
- `hyprsnow` (Optional, for desktop snow effects)
- `ml4w-dotfiles`

---

## 🚀 Installation

The installer uses **symlinks** to keep your configuration clean and easily updatable via `git pull`.

1. **Clone the repository:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/Hypr-Christmas.git
   cd Hypr-Christmas