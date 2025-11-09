#!/bin/bash
# =======================================
# SCRIPT: system_monitor.sh
#DESCRIPCIÓN: Muestra el uso de CPU, memoria y disco.
# =======================================

echo "📊 System Monitor - $(date)"
echo "----------------------------------"

# CPU usage
echo "💻 CPU usage:"
top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4 "% used"}'

# Memory usage
echo "🧠 Memory usage:"
free -m | awk 'NR==2{printf "Used: %sMB / Total: %sMB (%.2f%%)\n", $3,$2,$3*100/$2 }'

# Disk usage
echo "💽 Disk usage:"
df -h | awk '$NF=="/"{printf "Used: %s / Total: %s (%s)\n", $3,$2,$5}'
