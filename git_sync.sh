#!/bin/bash

# ===================================================
# Este script descarga los últimos cambios de un
# repositorio Git remoto y registra el resultado
# con una marca de tiempo.
# ===================================================

# Configuración del entorno
REPO_DIR="/home/kib/m11-java-development" # Ruta al directorio del repositorio Git 
BRANCH="main" # Rama de la cual hacer pull
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)" # Ruta absoluta del script
LOG_FILE="$SCRIPT_DIR/sync.log" # Archivo del log de la ejecución
# ---------------------------------------------------------------

echo "===== Git Sync Started ====="

# Verificar que el directorio exista y sea un repositorio Git
if [ ! -d "$REPO_DIR" ] || [ ! -d "$REPO_DIR/.git" ]; then
    echo "ERROR: Git repository not found at: $REPO_DIR"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ERROR: Git repo not found: $REPO_DIR" >> "$LOG_FILE"
    exit 1
fi

# Navegar al directorio del repositorio
cd "$REPO_DIR" || exit 1

# Ejecutar el git pull
echo "Pulling latest changes from origin/$BRANCH..."
OUTPUT=$(git pull origin "$BRANCH" 2>&1)
EXIT_CODE=$?

# Mostrar la salida
echo "$OUTPUT"

# Registrar el resultado con una marca de tiempo y concatenar al archivo de log
echo "[$(date '+%Y-%m-%d %H:%M:%S')] git pull origin $BRANCH | Exit code: $EXIT_CODE | $OUTPUT" >> "$LOG_FILE"

# Validar el resultado del git pull
if [ $EXIT_CODE -eq 0 ]; then
    echo "===== Git Sync Completed Successfully ====="
else
    echo "===== Git Sync Failed (exit code: $EXIT_CODE) ====="
fi

exit $EXIT_CODE
