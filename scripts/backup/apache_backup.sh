#!/bin/bash

set -euo pipefail
umask 077

BACKUP_DIR="/var/backups/devops/apache"
LOG_DIR="/var/log/devops/backup"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

BACKUP_FILE="${BACKUP_DIR}/apache_backup_${TIMESTAMP}.tar.gz"
LOG_FILE="${LOG_DIR}/apache_backup_${TIMESTAMP}.log"

mkdir -p "$BACKUP_DIR" "$LOG_DIR"

chmod 700 "$BACKUP_DIR" "$LOG_DIR"

{
    echo "======================================"
    echo "          APACHE BACKUP"
    echo "======================================"

    echo "Backup started: $(date)"
    echo

    tar -czf "$BACKUP_FILE" -C / etc/httpd var/www/html

    chmod 600 "$BACKUP_FILE"

    echo "Backup completed successfully."
    echo "Backup file: $BACKUP_FILE"
    echo

    ls -lh "$BACKUP_FILE"

    echo
    echo "Backup completed: $(date)"

} 2>&1 | tee "$LOG_FILE"
