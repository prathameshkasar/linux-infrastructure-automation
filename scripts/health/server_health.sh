#!/bin/bash

set -euo pipefail

REPORT_DIR="/var/log/devops/health"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
REPORT_FILE="${REPORT_DIR}/server_health_${TIMESTAMP}.log"

mkdir -p "$REPORT_DIR"
chmod 700 "$REPORT_DIR"

{
    echo "======================================"
    echo "       SERVER HEALTH REPORT"
    echo "======================================"

    echo "Date: $(date)"
    echo "Hostname: $(hostname)"
    echo

    echo "---------- UPTIME ----------"
    uptime
    echo

    echo "---------- CPU LOAD ----------"
    cat /proc/loadavg
    echo

    echo "---------- MEMORY USAGE ----------"
    free -h
    echo

    echo "---------- DISK USAGE ----------"
    df -hT
    echo

    echo "---------- TOP PROCESSES ----------"
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 11
    echo

    echo "---------- HEALTH CHECK COMPLETE ----------"

} > "$REPORT_FILE"

chmod 600 "$REPORT_FILE"

echo "Health report generated: $REPORT_FILE"
