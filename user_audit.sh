#!/bin/bash
# =======================================
# SCRIPT: user_audit.sh
#DESCRIPCIÓN: Lista todos los usuarios del sistema y cuenta cuántos hay.
# =======================================

echo "👥 Listing all system users:"
cut -d: -f1 /etc/passwd
echo "----------------------------"
echo "🔢 Total number of users: $(cut -d: -f1 /etc/passwd | wc -l)"
