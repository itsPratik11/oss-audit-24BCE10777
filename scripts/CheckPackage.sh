#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Pratik Kumawat | 24BCE10777
# Course: Open Source Software | OSS Capstone Project
# Software Under Audit: Git
# Usage: bash script2_package_inspector.sh [optional_package_name]
# ============================================================

# Checking if the software is actually on this machine
TARGET=${1:-git}

echo "--- Looking for: $TARGET ---"

# Checking if we are on Ubuntu/Debian or Fedora/CentOS
if [ -f /usr/bin/apt ]; then
    # Debian style check
    if dpkg -s $TARGET > /dev/null 2>&1; then
        echo "$TARGET is installed! Cool."
        # Just show the version and a tiny bit of info
        dpkg -s $TARGET | grep -E 'Version|Description' | head -n 3
    else
        echo "Can't find $TARGET. You might need to sudo apt install $TARGET."
    fi
else
    # RedHat style check
    if rpm -q $TARGET > /dev/null 2>&1; then
        echo "$TARGET is found on this RPM system."
        rpm -qi $TARGET | grep -E 'Version|Summary'
    else
        echo "$TARGET is missing."
    fi
fi

echo ""
echo "--- Philosophy Note ---"

# Using a case switch to give a quick fun fact about the tool
case $TARGET in
    git)
        echo "Git: Created by Linus Torvalds because BitKeeper wasn't open enough." ;;
    python*)
        echo "Python: A community-driven language where anyone can propose changes." ;;
    vlc)
        echo "VLC: Started by students and stays free to support all video formats." ;;
    *)
        echo "This is an open-source tool. It values sharing and transparency." ;;
esac
