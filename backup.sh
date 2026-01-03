#!/bin/bash

############################################
# Backup Script    
# Zips files and copies to remote server
############################################

# EDIT THESE VARIABLES
SOURCE_DIR="/var/www/html/blog"
BACKUP_NAME="xfusioncorp_blog.zip"
LOCAL_DIR="/backup"
REMOTE_USER="clint"
REMOTE_HOST="stbkp01.stratos.xfusioncorp.com"
REMOTE_DIR="/backup"

# Check if source exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "ERROR: Source directory not found: $SOURCE_DIR"
    exit 1
fi

# Check if zip is installed
if ! command -v zip &> /dev/null; then
    echo "ERROR: zip not installed. Run: sudo yum install zip -y"
    exit 1
fi

# Create local backup
echo "Creating backup..."
mkdir -p "$LOCAL_DIR"
cd /var/www/html || exit 1
zip -r "$LOCAL_DIR/$BACKUP_NAME" blog/

if [ $? -eq 0 ]; then
    echo "✓ Backup created: $LOCAL_DIR/$BACKUP_NAME"
else
    echo "✗ Backup failed!"
    exit 1
fi

# Copy to remote
echo "Copying to remote server..."
scp "$LOCAL_DIR/$BACKUP_NAME" "$REMOTE_USER@$REMOTE_HOST:$REMOTE_DIR/"

if [ $? -eq 0 ]; then
    echo "✓ Remote copy successful!"
    echo "✓ All done!"
else
    echo "✗ Remote copy failed!"
    exit 1
fi