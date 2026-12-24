#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

echo "============================================================"
echo " [BACKUP] Initiating Application & Config Backup Drill"
echo "============================================================"
START_TIME=$(date +%s)

cd "$ROOT_DIR/ansible"
ansible-playbook -i inventory.ini backup.yml

END_TIME=$(date +%s)
DURATION=$((END_TIME - START_TIME))

echo "============================================================"
echo " [SUCCESS] Backup completed successfully in ${DURATION}s."
if [ -f "$ROOT_DIR/backups/latest_backup.env" ]; then
    cat "$ROOT_DIR/backups/latest_backup.env"
fi
echo "============================================================"
