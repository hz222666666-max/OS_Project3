#!/bin/bash

show_menu() {
    echo
    echo "===== File Management System ====="
    echo "1. Create a new file"
    echo "2. Create a new directory"
    echo "3. List files and directories"
    echo "4. Copy a file"
    echo "5. Move or rename a file"
    echo "6. Delete a file"
    echo "7. Remove an empty directory"
    echo "8. Show file information"
    echo "9. Exit"
}

while true
do
    show_menu
    read -p "Enter your choice: " choice

    case $choice in
        1)
            read -p "Enter file name: " filename
            touch "$filename"
            echo "File created successfully!"
            ;;

        2)
            read -p "Enter directory name: " dirname
            mkdir -p "$dirname"
            echo "Directory created successfully!"
            ;;

        3)
            ls -lah
            ;;

        4)
            read -p "Enter source file: " source
            read -p "Enter destination: " destination

            if [ -f "$source" ]; then
                cp "$source" "$destination"
                echo "File copied successfully!"
            else
                echo "Source file not found!"
            fi
            ;;

        5)
            read -p "Enter source: " source
            read -p "Enter destination: " destination

            if [ -e "$source" ]; then
                mv "$source" "$destination"
                echo "Moved or renamed successfully!"
            else
                echo "Source not found!"
            fi
            ;;

        6)
            read -p "Enter file name to delete: " filename

            if [ -f "$filename" ]; then
                read -p "Are you sure? (y/n): " confirm

                if [ "$confirm" = "y" ]; then
                    rm "$filename"
                    echo "File deleted successfully!"
                else
                    echo "Deletion cancelled."
                fi
            else
                echo "File not found!"
            fi
            ;;

        7)
            read -p "Enter directory name: " dirname

            if [ -d "$dirname" ]; then
                rmdir "$dirname"

                if [ $? -eq 0 ]; then
                    echo "Empty directory removed successfully!"
                else
                    echo "Directory is not empty!"
                fi
            else
                echo "Directory not found!"
            fi
            ;;

        8)
            read -p "Enter file name: " filename

            if [ -e "$filename" ]; then
                ls -lh "$filename"
                stat "$filename"
            else
                echo "File not found!"
            fi
            ;;

        9)
            echo "Goodbye!"
            break
            ;;

        *)
            echo "Invalid choice! Please try again."
            ;;
    esac
done
