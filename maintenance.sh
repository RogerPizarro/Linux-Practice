#!/bin/bash
# =======================================
# SCRIPT: maintenance.sh
# DESCRIPCIÓN: Actualiza y limpia el sistema.
# =======================================

echo "🔧 Starting system maintenance..."
sudo apt update -y && sudo apt upgrade -y
sudo apt autoremove -y && sudo apt autoclean -y
echo "✅ Maintenance completed on $(date)"
