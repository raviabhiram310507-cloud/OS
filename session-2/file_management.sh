#!/usr/bin/env bash
set -eu

# Session 2 - Task 2 (Part B): Automated File Management Shell Script
# Uses variables, conditions, and loops to back up all .txt files from Source/ to Backup/.

SOURCE_DIR="${1:-Source}"
BACKUP_DIR="${2:-Backup}"
count=0

if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
    echo "Backup directory created"
fi

for file in "$SOURCE_DIR"/*.txt; do
    if [ -f "$file" ]; then
        if cp "$file" "$BACKUP_DIR/"; then
            echo "Copied: $file"
            count=$((count + 1))
        fi
    fi
done

echo "Total files copied: $count"
