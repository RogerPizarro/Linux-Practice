#!/bin/bash
# =======================================
# SCRIPT: cleanup_logs.sh
# DESCRIPCIÓN: Elimina logs con más de 7 días.
# =======================================

LOG_DIR="/var/log"
DAYS=7

echo "🧹 Cleaning logs older than $DAYS days in $LOG_DIR..."
sudo find "$LOG_DIR" -type f -mtime +$DAYS -exec rm -f {} \;
echo "✅ Cleanup completed on $(date)"
