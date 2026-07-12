#!/bin/bash

# This script restores the pi-agent-config to the default .pi/skills directory.

BACKUP_DIR=$(pwd)/skills
TARGET_DIR="$HOME/.pi/skills"

echo "🚀 Starting restoration of pi-agent skills..."

# Create target directory if it doesn't exist
mkdir -p "$TARGET_DIR"

# Copy skills from the backup directory to the target
echo "📂 Copying skills to $TARGET_DIR..."
cp -r "$BACKUP_DIR"/* "$TARGET_DIR/"

# Ensure scripts are executable
echo "⚙️  Setting permissions..."
find "$TARGET_DIR" -name "*.sh" -exec chmod +x {} +

echo "✅ Restoration complete!"
echo "You can now start using your custom skills again."
