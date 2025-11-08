#!/bin/bash
# backup.sh - Create compressed backups of important directories

BACKUP_SRC="/etc /home"
BACKUP_DEST="/var/backups"
DATE=$(date +%F)
FILENAME="system_backup_$DATE.tar.gz"

mkdir -p "$BACKUP_DEST"
tar -czf "$BACKUP_DEST/$FILENAME" $BACKUP_SRC

echo "Backup created at $BACKUP_DEST/$FILENAME"