#!/bin/bash

# Set up logging
LOG_FILE="/tmp/project_picker.log"
echo "$(date): Script started" > "$LOG_FILE"

# Define your master projects folder
PROJECT_DIR="$HOME/Coding_projects"

# Check if directory exists
if [ ! -d "$PROJECT_DIR" ]; then
    echo "$(date): ERROR - Directory $PROJECT_DIR does not exist" >> "$LOG_FILE"
    notify-send "Project Picker Error" "Directory $PROJECT_DIR not found"
    exit 1
fi

# Generate list of directories (only 1 level deep - direct subfolders)
echo "$(date): Scanning $PROJECT_DIR..." >> "$LOG_FILE"
cd "$PROJECT_DIR" || exit
OPTIONS=$(fd -t d -d 1 .)
echo "$(date): Found $(echo "$OPTIONS" | wc -l) directories" >> "$LOG_FILE"

# Check if we got any options
if [ -z "$OPTIONS" ]; then
    echo "$(date): No directories found" >> "$LOG_FILE"
    notify-send "Project Picker" "No projects found in $PROJECT_DIR"
    exit 1
fi

# Show wofi and get selection
echo "$(date): Launching wofi..." >> "$LOG_FILE"
SELECTED=$(echo "$OPTIONS" | wofi --show dmenu \
    --prompt "🚀 Open Project:" \
    --width 600 \
    --height 400 \
    --insensitive 2>> "$LOG_FILE")

WOOFI_EXIT_CODE=$?
echo "$(date): Wofi exited with code $WOOFI_EXIT_CODE, selected: '$SELECTED'" >> "$LOG_FILE"

# Exit if nothing selected or wofi was cancelled
if [ -z "$SELECTED" ] || [ $WOOFI_EXIT_CODE -ne 0 ]; then
    echo "$(date): Nothing selected or cancelled" >> "$LOG_FILE"
    exit 0
fi

# Build the full path and launch
FULL_PATH="$PROJECT_DIR/$SELECTED"
echo "$(date): Launching kitty with directory: $FULL_PATH" >> "$LOG_FILE"
kitty --working-directory "$FULL_PATH" -e nvim . &
KITTY_PID=$!
echo "$(date): Kitty launched with PID $KITTY_PID" >> "$LOG_FILE"
