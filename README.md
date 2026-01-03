# Website Backup Script 

* One script to backup your website and copy it to a remote server. 
* No password prompts, fully automated.

## What It Does
1. Zips your website files
2. Saves locally
3. Copies to backup server via SSH

## Quick Setup
```bash
# Install zip
sudo yum install zip -y

# Setup folders
sudo mkdir -p /scripts /backup
sudo chown $USER:$USER /scripts /backup

# Setup passwordless SSH
ssh-keygen -t rsa -b 2048 -N ""
ssh-copy-id user@backup-server

# Copy the script
cp backup.sh /scripts/
chmod +x /scripts/backup.sh

# Edit the variables at top of script
vim /scripts/backup.sh

# Run it
/scripts/backup.sh
```

## Automate It
```bash
crontab -e
# Add this line for daily backups at 2 AM:
0 2 * * * /scripts/backup.sh >> /var/log/backup.log 2>&1
```

## The Script Explained

**Variables (edit these):**
- `SOURCE_DIR` - What folder to backup
- `REMOTE_USER` - Username on backup server  
- `REMOTE_HOST` - Backup server address

**What happens:**
```
Your Server                            Backup Server
-----------                            -------------
/var/www/html/blog/
      ↓ ZIP
/backup/blog.zip  --------SCP------→  /backup/blog.zip
```

## Common Issues

**"Permission denied" when SSH:**
```bash
chmod 600 ~/.ssh/id_rsa
```

**"zip: command not found":**
```bash
sudo yum install zip -y
```

**Script works manually but not in cron:**
- Use full paths in script (like `/usr/bin/zip`)

