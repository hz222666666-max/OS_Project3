#!/bin/bash

# Script 6: Advanced Menu

PROJECT="$HOME/OS_Project"
REPORT="$PROJECT/reports/menu_report.txt"

mkdir -p "$PROJECT/reports"

show_menu() {
    echo
    echo "========== OS PROJECT MENU =========="
    echo "1. Create Directory"
    echo "2. Create File"
    echo "3. Search for File"
    echo "4. Display System Information"
    echo "5. Create Backup"
    echo "6. Exit"
    echo "==================================="
}

create_directory() {
    read -p "Enter directory name: " dirname

    if [ -d "$PROJECT/$dirname" ]; then
        echo "Directory already exists!"
    else
        mkdir -p "$PROJECT/$dirname"
        echo "Directory created successfully!"
    fi
}

create_file() {
    read -p "Enter file name: " filename

    if [ -f "$PROJECT/$filename" ]; then
        echo "File already exists!"
    else
        touch "$PROJECT/$filename"
        echo "File created successfully!"
    fi
}

search_file() {
    read -p "Enter file name to search: " filename

    find "$PROJECT" -type f -name "$filename"
}

system_info() {
    echo
    echo "===== SYSTEM INFORMATION ====="
    whoami
    date
    hostname
    pwd
    df -h
    free -h
}

create_backup() {
    SOURCE="$PROJECT/Test_Management"

    if [ -d "$SOURCE" ]; then
        BACKUP="$PROJECT/Test_Management/Backups/menu_backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"

        tar -czf "$BACKUP" -C "$PROJECT" Test_Management

        if [ $? -eq 0 ]; then
            echo "Backup created successfully!"
        else
            echo "Backup failed!"
        fi
    else
        echo "Source directory does not exist!"
    fi
}

while true
do
    show_menu

    read -p "Choose an option (1-6): " choice

    case "$choice" in

        1)
            create_directory
            ;;

        2)
            create_file
            ;;

        3)
            search_file
            ;;

        4)
            system_info
            ;;

        5)
            create_backup
            ;;

        6)
            echo "Exiting program..."
            echo "Program closed on $(date)" >> "$REPORT"
            break
            ;;

        *)
            echo "Invalid choice! Please try again."
            ;;
    esac

done
