#!/bin/bash

# ===== BACKUP SETTINGS =====

# What to backup
BACKUP_SRC="/home/$USER/data"

# Where to store backups
BACKUP_DEST="/home/$USER/backups"

# How long to keep backups (in days)
RETENTION_DAYS=7


# ===== LOGGING =====

LOG_FILE="./logs/toolkit.log"


# ===== SYSTEM HEALTH =====

# Alert if disk usage exceeds this %
DISK_THRESHOLD=80


# ===== ALERTS (optional for now) =====

ALERT_EMAIL="your-email@example.com"
