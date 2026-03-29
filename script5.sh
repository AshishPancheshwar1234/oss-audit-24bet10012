#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Ashish Pancheshwar
# Course: Open Source Software | Chosen Software: Python
# Purpose: Asks the user 3 questions interactively and
#          generates a personalised open source manifesto
# ============================================================

DATE=$(date '+%d %B %Y')
OUTPUT="manifesto_$(whoami).txt"

echo "============================================================"
echo "       OPEN SOURCE MANIFESTO GENERATOR"
echo "============================================================"
echo ""
echo "Answer three questions below."
echo ""

read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo "ERROR: All answers are required."
    exit 1
fi

echo "============================================================" > "$OUTPUT"
echo "MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "Generated on: $DATE" >> "$OUTPUT"
echo "By: $(whoami)" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "Every day, I use $TOOL, and it reminds me that open source" >> "$OUTPUT"
echo "is built on sharing and trust." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "To me, freedom means $FREEDOM. In software, that means I" >> "$OUTPUT"
echo "should have the right to use, study, and improve the tools" >> "$OUTPUT"
echo "that I depend on." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "If I build $BUILD, I would like to share it openly so that" >> "$OUTPUT"
echo "others can learn from it, improve it, and use it to create" >> "$OUTPUT"
echo "something even better." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "Open source is not just code. It is a way of helping others" >> "$OUTPUT"
echo "and building technology together." >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"

echo ""
echo "Manifesto saved to $OUTPUT"
echo ""
cat "$OUTPUT"
