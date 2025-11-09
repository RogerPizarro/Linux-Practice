#!/bin/bash
# =======================================
# SCRIPT: backup_home.sh
#DESCRIPCIÓN: Genera un backup comprimido del directorio HOME.
# =======================================

BACKUP_DIR="/home/$USER/backups"
FILENAME="backup-$(date +%F).tar.gz"

echo "💾 Creating backup for /home/$USER..."

# Crea el directorio de respaldo si no existe
mkdir -p "$BACKUP_DIR"

# Comprime todo el HOME y lo guarda con fecha
tar -czf "$BACKUP_DIR/$FILENAME" /home/$USER/

echo "✅ Backup created successfully at: $BACKUP_DIR/$FILENAME"
