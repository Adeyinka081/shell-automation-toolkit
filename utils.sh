#!/bin/bash

# Load config
source ./config.sh

# ===== LOG FUNCTION =====
log() {
    MESSAGE=$1
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $MESSAGE" | tee -a "$LOG_FILE"
}

# ===== ALERT FUNCTION =====
alert() {
    MESSAGE=$1
    log "ALERT: $MESSAGE"

    # Optional: email alert (only works if mail is configured)
    # echo "$MESSAGE" | mail -s "System Alert" $ALERT_EMAIL
}
