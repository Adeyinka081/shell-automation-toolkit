#!/bin/bash

# Load config and utils
source ./config.sh
source ./utils.sh

# Timestamp for unique backup name
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

# Backup file name
BACKUP_FILE="$BACKUP_DEST/backup_$TIMESTAMP.tar.gz"

# Create destination if it doesn't exist
mkdir -p "$BACKUP_DEST"

log "Starting backup..."

# Create backup
tar -czf "$BACKUP_FILE" "$BACKUP_SRC"

# Check if backup was successful
if [ $? -eq 0 ]; then
    log "Backup successful: $BACKUP_FILE"
else
    alert "Backup failed!"
fi

# Delete old backups
find "$BACKUP_DEST" -type f -mtime +$RETENTION_DAYS -exec rm -f {} \;

log "Old backups cleaned"
