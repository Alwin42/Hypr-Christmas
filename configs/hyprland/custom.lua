-- Hypr-Christmas borders (loaded last, overrides HyprMod)
hl.config({
    general = {
        border_size = 2,
        col = {
            active_border   = "rgba(da2c38ff)",
            inactive_border = "rgba(226f54ff)",
        },
    },
})

hl.on("hyprland.start", function()
    hl.exec_cmd("pgrep -x hyprsnow >/dev/null || hyprsnow")
end)
