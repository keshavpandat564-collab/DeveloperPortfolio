#!/bin/bash
# Author: Keshav Pandat (Roll No: 2601730156)
# Description: Automated Folder Backup Script

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Folder '$SOURCE_DIR' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")" 2>/dev/null

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)
    echo "Backup created successfully!"
    echo "Backup File: $BACKUP_FILE"
    echo "Backup Size: $SIZE"
    echo "[$TIMESTAMP] SUCCESS: Backed up '$SOURCE_DIR' to '$BACKUP_FILE' ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    echo "[$TIMESTAMP] FAILED: Could not back up '$SOURCE_DIR'" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
