#!/bin/bash

# Script 5: Backup and Restore

SOURCE="$HOME/OS_Project/Test_Management"
BACKUP_DIR="$HOME/OS_Project/Test_Management/Backups"
REPORT="$HOME/OS_Project/reports/backup_report.txt"
RESTORE_DIR="$HOME/OS_Project/Restored_Test_Management"

mkdir -p "$BACKUP_DIR"
mkdir -p "$HOME/OS_Project/reports"

echo "===== BACKUP AND RESTORE REPORT =====" >> "$REPORT"

create_backup() {
    if [ -d "$SOURCE" ]; then

        BACKUP_NAME="backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"
        BACKUP_PATH="$BACKUP_DIR/$BACKUP_NAME"

        tar -czf "$BACKUP_PATH" \
            --exclude="Test_Management/Backups" \
            -C "$(dirname "$SOURCE")" \
            "$(basename "$SOURCE")"

        if [ $? -eq 0 ]; then
            echo "Backup created successfully!"
            echo "$BACKUP_PATH"
            echo "Backup created: $BACKUP_PATH" >> "$REPORT"
        else
            echo "Backup failed!"
            echo "Backup failed!" >> "$REPORT"
        fi
    else
        echo "Error: Source directory does not exist!"
    fi
}

list_backups() {
    echo
    echo "Available backups:"
    ls -lh "$BACKUP_DIR"
}

restore_backup() {
    backups=("$BACKUP_DIR"/backup_*.tar.gz)

    if [ ! -f "${backups[0]}" ]; then
        echo "No backups available!"
        return
    fi

    echo "Choose a backup to restore:"
    select backup in "${backups[@]}"; do
        if [ -n "$backup" ]; then

            mkdir -p "$RESTORE_DIR"

            tar -xzf "$backup" -C "$RESTORE_DIR"

            if [ $? -eq 0 ]; then
                echo "Restore completed successfully!"
                echo "Restored files in: $RESTORE_DIR"
                echo "Restored: $backup" >> "$REPORT"
            else
                echo "Restore failed!"
                echo "Restore failed!" >> "$REPORT"
            fi

            break
        else
            echo "Invalid choice. Try again."
        fi
    done
}

while true; do
    echo
    echo "===== BACKUP AND RESTORE MENU ====="
    echo "1. Create Backup"
    echo "2. Restore Backup"
    echo "3. List Backups"
    echo "4. Exit"

    read -p "Enter your choice: " choice

    case "$choice" in
        1)
            create_backup
            ;;
        2)
            restore_backup
            ;;
        3)
            list_backups
            ;;
        4)
            echo "Exiting program..."
            break
            ;;
        *)
            echo "Invalid choice!"
            ;;
    esac
done
