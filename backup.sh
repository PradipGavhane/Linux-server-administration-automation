#!/bin/bash

SOURCE="/var/www/html"
DEST="/opt/devops-project/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

mkdir -p "$DEST"

tar -czf "$DEST/website-backup-$DATE.tar.gz" "$SOURCE"

if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
else
    echo "Backup failed!"
fi
