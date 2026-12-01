#!/bin/bash

# Script 5: Backup and Restore

SOURCE="$HOME/OS_Project/Test_Management"
BACKUP_DIR="$HOME/OS_Project/Test_Management/Backups"
REPORT="$HOME/OS_Project/reports/backup_report.txt"

mkdir -p "$BACKUP_DIR"
mkdir -p "$HOME/OS_Project/reports"

echo "===== BACKUP AND RESTORE REPORT =====" > "$REPORT"

echo "Backup and Restore Script"
echo "========================="

# Check if source directory exists
if [ -d "$SOURCE" ]; then

    BACKUP_NAME="backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"
    BACKUP_PATH="$BACKUP_DIR/$BACKUP_NAME"

    # Create backup
    tar -czf "$BACKUP_PATH" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

    if [ $? -eq 0 ]; then
        echo "Backup created successfully!"
        echo "$BACKUP_PATH"

        echo "Backup created successfully: $BACKUP_PATH" >> "$REPORT"

    else
        echo "Backup failed!"
        echo "Backup failed!" >> "$REPORT"
    fi

else

    echo "Error: Source directory does not exist!"
    echo "Source directory does not exist!" >> "$REPORT"

fi

# List available backups
echo
echo "Available backups:"
ls -lh "$BACKUP_DIR"

echo
echo "Report saved to:"
echo "$REPORT"
