#!/bin/bash

# ===================================================
# Este script instala un cron job que ejecuta
# git_sync.sh automáticamente cada 15 minutos.
# ===================================================

# Ruta absoluta del script
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SYNC_SCRIPT="$SCRIPT_DIR/git_sync.sh"

# La expresión CRON: ejecutar cada 15 minutos
CRON_SCHEDULE="*/15 * * * *"
CRON_JOB="$CRON_SCHEDULE $SYNC_SCRIPT"

# Verificar que git_sync.sh exista
if [ ! -f "$SYNC_SCRIPT" ]; then
    echo "ERROR: git_sync.sh not found at: $SYNC_SCRIPT"
    exit 1
fi

# Verificar si el cron job ya existe antes de agregarlo
if crontab -l 2>/dev/null | grep -qF "$SYNC_SCRIPT"; then
    echo "Cron job already exists. Current crontab:"
    crontab -l
    exit 0
fi

# Evita duplicados: Agregar el nuevo cron job al crontab actual
(crontab -l 2>/dev/null; echo "$CRON_JOB") | crontab -

# Mostrar mensaje de éxito y la crontab actual
echo "===== Cron Job Installed Successfully ====="
echo ""
echo "Schedule: Every 15 minutes ($CRON_SCHEDULE)"
echo "Script:   $SYNC_SCRIPT"
echo ""
echo "Current crontab:"
crontab -l
echo ""
echo "To remove this job later, run: crontab -e  (and delete the line)"