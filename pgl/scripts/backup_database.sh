#!/usr/bin/env bash
set -euo pipefail
: "${MYSQL_USER:?Set MYSQL_USER before running}"
DATABASE="${DATABASE:-africa_business}"
BACKUP_DIR="${BACKUP_DIR:-./backups}"
mkdir -p "$BACKUP_DIR"
mysqldump -u "$MYSQL_USER" -p --single-transaction --routines --triggers --events "$DATABASE" > "$BACKUP_DIR/${DATABASE}_$(date +%Y%m%d_%H%M).sql"
