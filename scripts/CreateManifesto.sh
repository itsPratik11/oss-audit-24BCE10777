#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Pratik Kumawat | 24BCE10777
# Course: Open Source Software | OSS Capstone Project
# Software Under Audit: Git
# ============================================================

# A small interactive tool to write an OSS manifesto
OUT_FILE="my_philosophy.txt"

echo "--- Open Source Manifesto Maker ---"
echo "Tell me what you think about OSS."
echo ""

# Asking the user for their thoughts
read -p "What's your favorite open tool? " MY_TOOL
read -p "In one word, what is freedom? " FREEDOM_WORD
read -p "What project would you like to build? " PROJECT_NAME

# Making sure they didn't leave them blank
if [[ -z "$MY_TOOL" || -z "$FREEDOM_WORD" ]]; then
    echo "Please answer all the questions next time!"
    exit 1
fi

# Writing the file
echo "Creating your file..."
echo "MY OPEN SOURCE MANIFESTO" > $OUT_FILE
echo "Created by: $(whoami) on $(date)" >> $OUT_FILE
echo "----------------------------------------" >> $OUT_FILE
echo "I use $MY_TOOL every single day." >> $OUT_FILE
echo "To me, software freedom is about $FREEDOM_WORD." >> $OUT_FILE
echo "I hope to one day share my project, $PROJECT_NAME, with the world." >> $OUT_FILE
echo "I believe code should be open for everyone to see and fix." >> $OUT_FILE
echo "----------------------------------------" >> $OUT_FILE

echo "Done! You can read it by typing: cat $OUT_FILE"
