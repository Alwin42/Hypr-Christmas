#!/usr/bin/env bash
if pgrep -x hyprsnow >/dev/null 2>&1; then
    pkill -x hyprsnow
    notify-send "Hypr-Christmas" "Snow stopped"
else
    hyprsnow >/dev/null 2>&1 &
    notify-send "Hypr-Christmas" "Let it snow!"
fi
