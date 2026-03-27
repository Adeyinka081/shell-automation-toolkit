#!/bin/bash

# Load config and utils
source ./config.sh
source ./utils.sh

log "Running health checks..."

# ===== CPU LOAD =====
LOAD=$(uptime | awk -F'load average:' '{ print $2 }')
log "CPU Load:$LOAD"

# ===== MEMORY =====
FREE_MEM=$(free -m | awk '/Mem:/ {print $4}')
log "Free Memory: ${FREE_MEM}MB"

# ===== DISK USAGE =====
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
log "Disk Usage: ${DISK_USAGE}%"

# Alert if disk usage is too high
if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    alert "Disk usage critical: ${DISK_USAGE}%"
fi

# ===== DOCKER STATUS =====
if command -v docker >/dev/null; then
    if ! systemctl is-active --quiet docker; then
        alert "Docker is not running!"
    else
        log "Docker is running"
    fi
fi

log "Health check completed"
