#!/bin/bash
TARGET_WS="$1"
SPEC=$(hyprctl monitors -j | jq -r ".[] | select(.focused == true) | .specialWorkspace.name")
if [ -n "$SPEC" ]; then
    NAME="${SPEC#special:}"
    hyprctl dispatch "hl.dsp.workspace.toggle_special('$NAME')"
fi
hyprctl dispatch "hl.dsp.focus({ workspace = $TARGET_WS })"

