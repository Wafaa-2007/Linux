#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo."
    exit 1
fi

BASE_DIR="/opt/TechNova"
BACKUP_DIR="/opt/TechNova_backups"
STAMP=$(date +%Y%m%d_%H%M%S)

if [ ! -d "$BASE_DIR" ]; then
    echo "Company directory not found. Run Setup_company.sh first."
    exit 1
fi

mkdir -p "$BACKUP_DIR"
chmod 700 "$BACKUP_DIR"

echo "1. find: all .txt files in the company directory"
find "$BASE_DIR" -type f -name "*.txt"

echo ""
echo "2. find: files modified in the last 7 days"
find "$BASE_DIR" -type f -mtime -7

echo ""
echo "3. find: backup copies"
find "$BASE_DIR" -type f -name "*backup*"

echo ""
echo "4. grep: files containing the word 'CONFIDENTIAL'"
grep -rn "CONFIDENTIAL" "$BASE_DIR"

echo ""
echo "5. grep: Finance lines containing 'Profit' (case-insensitive)"
grep -rni "profit" "$BASE_DIR/Finance"

echo ""
echo "6. Full company backup"
FULL_BACKUP="$BACKUP_DIR/technova_full_$STAMP.tar.gz"
if tar -czf "$FULL_BACKUP" -C "$(dirname "$BASE_DIR")" "$(basename "$BASE_DIR")"; then
    echo "Backup completed: $FULL_BACKUP"
else
    echo "Error: full backup failed!"
    exit 1
fi

echo ""
echo "7. Finance Department backup"
FIN_BACKUP="$BACKUP_DIR/finance_backup_$STAMP.tar.gz"
if tar -czf "$FIN_BACKUP" -C "$BASE_DIR" Finance; then
    echo "Backup completed: $FIN_BACKUP"
else
    echo "Error: Finance backup failed!"
    exit 1
fi

echo ""
echo "8. Verify backups"
ls -lh "$BACKUP_DIR"
tar -tzf "$FIN_BACKUP"

echo ""
echo "Search and Backup Completed Successfully."
