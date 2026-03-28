#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Pratik Kumawat | 24BCE10777
# Course: Open Source Software | OSS Capstone Project
# Software Under Audit: Git
# Usage: bash script4_log_analyzer.sh /var/log/syslog [keyword]
# ============================================================

# This searches through a log file for a specific word (errors, etc.)
FILE_PATH=$1
SEARCH_WORD=${2:-error}   # Defaults to 'error' if you don't type anything
HITS=0

# Making sure the user actually gave us a file
if [ -z "$FILE_PATH" ]; then
    echo "Oops! You forgot the file path."
    echo "Try: bash script4_log_analyzer.sh /var/log/syslog"
    exit 1
fi

if [ ! -f "$FILE_PATH" ]; then
    echo "That file doesn't exist. Check your path."
    exit 1
fi

echo "Scanning $FILE_PATH for '$SEARCH_WORD'..."

# Reading it line by line
while read -r LINE; do
    # -i makes it case-insensitive so it finds ERROR or error
    if echo "$LINE" | grep -iq "$SEARCH_WORD"; then
        HITS=$((HITS + 1))
    fi
done < "$FILE_PATH"

echo "Finished! Found it $HITS times."

# Showing the last 3 matches to be helpful
if [ $HITS -gt 0 ]; then
    echo "Here are the most recent ones:"
    grep -i "$SEARCH_WORD" "$FILE_PATH" | tail -n 3
fi
