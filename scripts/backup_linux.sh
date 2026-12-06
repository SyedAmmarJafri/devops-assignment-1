#!/bin/bash
# Makes a backup of ~/assignment/linux

SRC="$HOME/assignment/linux"
DEST_DIR="$HOME/assignment/backups"

# stop with an error if the source folder is missing
if [ ! -d "$SRC" ]; then
    echo "Error: source folder $SRC does not exist" >&2
    exit 1
fi

# create the backup folder if it is missing
mkdir -p "$DEST_DIR"

timestamp=$(date +%Y-%m-%d-%H%M)
tar -czf "$DEST_DIR/linux-$timestamp.tar.gz" -C "$HOME/assignment" linux

echo "Backup created: $DEST_DIR/linux-$timestamp.tar.gz"
