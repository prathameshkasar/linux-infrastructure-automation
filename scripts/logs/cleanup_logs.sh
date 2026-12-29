#!/bin/bash

set -euo pipefail

LOG_DIR="/var/log/devops/backup"
RETENTION_DAYS=7

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
CLEANUP_LOG="/var/log/devops/backup/cleanup_${TIMESTAMP}.log"

mkdir -p "$LOG_DIR"

echo "Log cleanup started: $(date)" | tee "$CLEANUP_LOG"

echo "Removing .log files older than ${RETENTION_DAYS} days." |
    tee -a "$CLEANUP_LOG"

find "$LOG_DIR" \
    -maxdepth 1 \
    -type f \
    -name "*.log" \
    -mtime +"$RETENTION_DAYS" \
    ! -name "$(basename "$CLEANUP_LOG")" \
    -print \
    -delete |
    tee -a "$CLEANUP_LOG"

echo "Log cleanup completed: $(date)" | tee -a "$CLEANUP_LOG"
