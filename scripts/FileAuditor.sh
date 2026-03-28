#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Pratik Kumawat | 24BCE10777
# Course: Open Source Software | OSS Capstone Project
# Software Under Audit: Git
# ============================================================

# Script to check folder sizes and who owns them

# List of folders I want to check
FOLDERS_TO_CHECK="/etc /var/log /home /tmp /usr/bin"

echo "Folder Audit - $(date)"
echo "--------------------------------------------------"

# Header for my table
printf "%-15s %-15s %-10s\n" "FOLDER" "PERMISSIONS" "SIZE"

for ITEM in $FOLDERS_TO_CHECK; do
    if [ -d "$ITEM" ]; then
        # Getting the first column of ls -ld for perms
        PROPS=$(ls -ld $ITEM | awk '{print $1}')
        # Getting just the size number from du
        SPACE=$(du -sh $ITEM 2>/dev/null | cut -f1)

        printf "%-15s %-15s %-10s\n" "$ITEM" "$PROPS" "$SPACE"
    else
        echo "$ITEM - Not found on this PC."
    fi
done

echo "--------------------------------------------------"

# Double check the config for Git specifically
echo "Checking Git Config files..."
if [ -f ~/.gitconfig ]; then
    echo "Found your local Git config. Here are the permissions:"
    ls -l ~/.gitconfig
else
    echo "No .gitconfig in your home folder yet."
fi
