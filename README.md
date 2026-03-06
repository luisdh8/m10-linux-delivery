# M10 - Automatización de Sincronización con Git

## Integrantes del equipo

| Integrante |
|------|
| Clay Gutierrez - A01220835|
| Alfredo Carmona - A01707658|
| Luis Díaz - A01639435|
| Emilio Hernández - A01637284|

## Descripción general
Este repositorio contiene dos scripts de Bash que automatizan la sincronización de un código fuente desde un repositorio remoto de Git.

## Scripts

### `git_sync.sh`

Script que realiza un `git pull` desde un repositorio remoto y registra el resultado con una marca de tiempo en un archivo de log (`sync.log`).

**Funcionalidades:**
- Verifica que el directorio del repositorio exista y sea un repositorio Git válido
- Ejecuta `git pull origin main` para descargar los últimos cambios
- Registra cada ejecución con fecha, hora y resultado en `sync.log`

**Configuración:**
Edita las variables al inicio del script según tu proyecto:
```bash
REPO_DIR="/home/kib/m11-java-development"  # Ruta a tu repositorio clonado
BRANCH="main"                               # Rama a sincronizar
```

**Uso:**
```bash
./git_sync.sh
```

---

### `auto_sync.sh`

Script que instala un cron job para ejecutar `git_sync.sh` automáticamente cada 15 minutos.

**Funcionalidades:**
- Verifica que `git_sync.sh` exista antes de instalar el cron job
- Evita duplicados: no agrega el job si ya está instalado
- Conserva los cron jobs existentes al agregar el nuevo

**Uso:**
```bash
./auto_sync.sh
```

**Verificar el cron job instalado:**
```bash
crontab -l
```

**Eliminar el cron job:**
```bash
crontab -e
# Elimina la línea que contiene git_sync.sh y guarda el archivo
```

---

## Video Demostrativo

Se incluye un video demostrando el funcionamiento completo de ambos scripts. Puedes encontrarlo en este repositorio.

---

## Ejecución Rápida

```bash
# 1. Ejecutar la sincronización manualmente
./git_sync.sh

# 2. Instalar la automatización cada 15 minutos
./auto_sync.sh

# 3. Verificar que el cron job fue instalado
crontab -l

# 4. Ver el registro de sincronizaciones
cat sync.log
```
