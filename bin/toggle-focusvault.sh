#!/bin/bash
APP_CMD="/home/mesh/Coding_projects/todo/start-focusvault.sh"
TARGET_CLASS="focusvault"
WINDOW_ADDR=$(hyprctl clients -j | jq -r ".[] | select(.class == \"$TARGET_CLASS\") | .address" | head -1)
if [ -n "$WINDOW_ADDR" ]; then
    WORKSPACE_NAME=$(hyprctl clients -j | jq -r ".[] | select(.address == \"$WINDOW_ADDR\") | .workspace.name")
    if [[ "$WORKSPACE_NAME" != "special:focusvault" ]]; then
        hyprctl dispatch "hl.dsp.focus({ window = 'address:$WINDOW_ADDR' })"
        hyprctl dispatch "hl.dsp.window.move({ workspace = 'special:focusvault', silent = true })"
    fi
    hyprctl dispatch "hl.dsp.workspace.toggle_special('focusvault')"
    exit 0
fi
PID=$(pgrep -f "electron/dist/electron" | head -1)
if [ -n "$PID" ]; then
    kill -SIGUSR1 "$PID"
else
    notify-send "FocusVault" "Starting..."
    $APP_CMD &
fi
