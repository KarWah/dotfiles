#!/bin/bash

# Define explicit paths
SOURCE_DIR="/home/mesh/dotfiles/hypr"
TARGET_DIR="/home/mesh/.config/hypr"
BACKUP_DIR="/home/mesh/.config/hypr_backup_$(date +%Y%m%d_%H%M%S)"

echo "Starting Hyprland dotfile deployment..."

# Pre-flight check: Ensure the source actually exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory $SOURCE_DIR does not exist. Aborting."
    exit 1
fi

# Conflict resolution: Backup existing configs if found
if [ -e "$TARGET_DIR" ] || [ -L "$TARGET_DIR" ]; then
    echo "Found existing config at $TARGET_DIR."
    echo "Moving to $BACKUP_DIR..."
    mv "$TARGET_DIR" "$BACKUP_DIR"
fi

# Symlink generation
echo "Creating symbolic link..."
ln -s "$SOURCE_DIR" "$TARGET_DIR"

echo "Success! $TARGET_DIR is now linked to $SOURCE_DIR."
