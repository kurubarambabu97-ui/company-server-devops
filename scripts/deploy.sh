#!/bin/bash

APP_DIR="$HOME/Company-Server/application"
BACKUP_DIR="$HOME/Company-Server/backup"
LOG_FILE="$HOME/Company-Server/logs/deployment.log"

echo "Starting deployment..."

if [ ! -f "$APP_DIR/app.txt" ]; then
    echo "Application file not found!"
    exit 1
fi

mkdir -p "$BACKUP_DIR"

cp "$APP_DIR/app.txt" "$BACKUP_DIR/app-$(date +%F-%H%M%S).txt"

echo "Application backup completed."

echo "Application deployment completed on $(date)" >> "$LOG_FILE"

echo "Deployment successful!"
