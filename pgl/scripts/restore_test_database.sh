#!/usr/bin/env bash
set -euo pipefail
: "${MYSQL_USER:?Set MYSQL_USER before running}"
: "${BACKUP_FILE:?Set BACKUP_FILE to the backup SQL file}"
TEST_DATABASE="${TEST_DATABASE:-africa_business_test}"
mysql -u "$MYSQL_USER" -p -e "CREATE DATABASE IF NOT EXISTS $TEST_DATABASE CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -u "$MYSQL_USER" -p "$TEST_DATABASE" < "$BACKUP_FILE"
mysql -u "$MYSQL_USER" -p "$TEST_DATABASE" -e "SELECT COUNT(*) AS clients FROM Client; SELECT COUNT(*) AS ventes FROM Vente; SELECT COUNT(*) AS factures FROM Facture;"
