#!/bin/bash
TARGET_SPECIAL="discord"
WINDOW_ADDR=$(hyprctl clients -j | jq -r ".[] | select((.class | ascii_downcase) == \"discord\") | .address" | head -1)
if [ -n "$WINDOW_ADDR" ]; then
    WORKSPACE_NAME=$(hyprctl clients -j | jq -r ".[] | select(.address == \"$WINDOW_ADDR\") | .workspace.name")
    if [[ "$WORKSPACE_NAME" != "special:$TARGET_SPECIAL" ]]; then
        hyprctl dispatch "hl.dsp.focus({ window = 'address:$WINDOW_ADDR' })"
        hyprctl dispatch "hl.dsp.window.move({ workspace = 'special:$TARGET_SPECIAL', silent = true })"
    fi
    hyprctl dispatch "hl.dsp.workspace.toggle_special('$TARGET_SPECIAL')"
    exit 0
fi
app2unit -- discord &

