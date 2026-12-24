#!/bin/bash

set -euo pipefail

SOURCE="/var/www/html"
DEST="/opt/devops-project/backups"
LOG="/opt/devops-project/backup.log"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP="$DEST/website-backup-$DATE.tar.gz"

mkdir -p "$DEST"

echo "[$(date)] Starting backup..." >> "$LOG"

if [ ! -d "$SOURCE" ]; then
    echo "[$(date)] ERROR: Source directory not found!" >> "$LOG"
    exit 1
fi

if tar -czf "$BACKUP" "$SOURCE" 2>> "$LOG"; then
    echo "[$(date)] Backup completed: $BACKUP" >> "$LOG"
    echo "Backup completed successfully!"
else
    echo "[$(date)] ERROR: Backup failed!" >> "$LOG"
    exit 1
fi
