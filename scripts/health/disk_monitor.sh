#!/bin/bash

set -euo pipefail

THRESHOLD=80
LOG_DIR="/var/log/devops/health"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_FILE="${LOG_DIR}/disk_monitor_${TIMESTAMP}.log"

mkdir -p "$LOG_DIR"
chmod 700 "$LOG_DIR"

echo "Disk monitoring started: $(date)" | tee "$LOG_FILE"
echo "Warning threshold: ${THRESHOLD}%" | tee -a "$LOG_FILE"

df -P -x tmpfs -x devtmpfs | awk 'NR>1 {print $5, $6}' |
while read -r USAGE MOUNTPOINT; do

    USAGE=${USAGE%\%}

    if [ "$USAGE" -ge "$THRESHOLD" ]; then
        echo "WARNING: $MOUNTPOINT usage is ${USAGE}%" |
            tee -a "$LOG_FILE"
    else
        echo "OK: $MOUNTPOINT usage is ${USAGE}%" |
            tee -a "$LOG_FILE"
    fi

done

echo "Disk monitoring completed: $(date)" | tee -a "$LOG_FILE"
