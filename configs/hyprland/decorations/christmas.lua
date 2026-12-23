-- name: "Christmas"
hl.config({
    decoration = {
        rounding = 12,
        active_opacity = 1.0,
        inactive_opacity = 0.92,
        fullscreen_opacity = 1.0,
        rounding_power = 2,
        shadow = {
            enabled = true, range = 15, render_power = 3,
            color = "rgba(f4f0bb40)",
        },
        blur = {
            enabled = true, size = 5, passes = 2,
            new_optimizations = true, ignore_opacity = true,
            xray = true, vibrancy = 0.15,
        },
    },
})
