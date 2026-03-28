#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: Pratik Kumawat | 24BCE10777
# Course: Open Source Software | OSS Capstone Project
# Software Under Audit: Git
# ============================================================

# Just setting some basic info for the header
ME="Pratik Kumawat"
MY_ID="24BCE10777"
APP="Git"

# Grabbing system stats using standard commands
OS_NAME=$(grep "PRETTY_NAME" /etc/os-release | cut -d'=' -f2 | tr -d '"')
MY_KERNEL=$(uname -r)
CURRENT_USER=$(whoami)
HOW_LONG_ON=$(uptime -p)
RIGHT_NOW=$(date)

echo "----------------------------------------------------"
echo "           OSS PROJECT: SYSTEM IDENTITY             "
echo "----------------------------------------------------"
echo "Student Name : $ME"
echo "ID Number    : $MY_ID"
echo "Project Focus: $APP"
echo "----------------------------------------------------"

# Printing the actual stats
echo "OS running   : $OS_NAME"
echo "Kernel ver   : $MY_KERNEL"
echo "Who is logged: $CURRENT_USER"
echo "User Home    : $HOME"
echo "System Uptime: $HOW_LONG_ON"
echo "Current Time : $RIGHT_NOW"
echo "----------------------------------------------------"

# A quick note on the licenses involved
echo "Quick License Check:"
echo "The Linux Kernel is under GPL v2."
echo "My choice ($APP) is also covered by GPL v2."
echo "----------------------------------------------------"
