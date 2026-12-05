#!/bin/bash

BACKUP_DIR="$HOME/log_backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
SSH=$(ssh username@192.168.1.100)

case "$1" in

    -h|--help)
        echo "Usage: $0 <directory>"
        echo "Example: $0 /var/log"
        exit 0
        ;;

    "")
        echo "Error: Please provide a directory."
        exit 1
        ;;

    *)
        if [[ ! -d "$1" ]]; then
            echo "Error: Directory does not exist."
            exit 1
        fi

        mkdir -p "$BACKUP_DIR"

        tar -czvf "$BACKUP_DIR/log_backup_$DATE.tar.gz" -C "$1" .

        echo "Backup completed successfully!"
        ;;
esac

# sending the backup file 
scp $HOME/log_backups* $SSH
