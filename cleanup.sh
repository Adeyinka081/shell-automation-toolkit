#!/bin/bash

# Load config and utils
source ./config.sh
source ./utils.sh

log "Starting cleanup..."

# ===== CLEAR TEMP FILES =====
log "Cleaning /tmp directory..."
rm -rf /tmp/*

# ===== CLEAN OLD LOG FILES =====
log "Removing old log files..."
find /var/log -type f -name "*.log" -mtime +7 -exec rm -f {} \;

# ===== CLEAN PACKAGE CACHE (Ubuntu/Debian) =====
if command -v apt >/dev/null; then
    log "Cleaning apt cache..."
    sudo apt autoremove -y
    sudo apt clean
fi

# ===== CLEAN DOCKER =====
if command -v docker >/dev/null; then
    log "Cleaning Docker resources..."
    docker system prune -af
fi

log "Cleanup completed"
