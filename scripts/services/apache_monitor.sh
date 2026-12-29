#!/bin/bash

set -uo pipefail

PROJECT_DIR="$HOME/linux-infrastructure-automation"
ANSIBLE_DIR="${PROJECT_DIR}/ansible"
LOG_DIR="${PROJECT_DIR}/reports/logs"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_FILE="${LOG_DIR}/apache_monitor_${TIMESTAMP}.log"

mkdir -p "$LOG_DIR"

cd "$ANSIBLE_DIR"

{
    echo "======================================"
    echo "       APACHE SERVICE MONITOR"
    echo "======================================"
    echo "Date: $(date)"
    echo

    if ansible dev -b -m ansible.builtin.command \
        -a "systemctl is-active --quiet httpd"; then

        echo "Apache is running."

    else

        echo "WARNING: Apache is not running."
        echo "Attempting to start Apache..."

        if ansible dev -b -m ansible.builtin.service \
            -a "name=httpd state=started enabled=true"; then

            echo "Apache recovery command completed."

        else

            echo "ERROR: Apache could not be started."
        fi
    fi

    echo
    echo "Monitoring completed: $(date)"

} 2>&1 | tee "$LOG_FILE"
