#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Ashish Pancheshwar
# Course: Open Source Software | Chosen Software: Python
# Purpose: Reads a log file, counts keyword occurrences,
#          and prints a summary with matching lines
# Usage  : ./script4.sh /path/to/logfile [keyword]
# Example: ./script4.sh /var/log/dpkg.log python
# ============================================================

LOGFILE=$1
KEYWORD=${2:-"python"}

COUNT=0
LINE_NUM=0

if [ -z "$LOGFILE" ]; then
    echo "============================================================"
    echo "  ERROR: No log file specified."
    echo "  Usage: ./script4.sh /path/to/logfile [keyword]"
    echo "============================================================"
    exit 1
fi

if [ ! -f "$LOGFILE" ]; then
    echo "============================================================"
    echo "  ERROR: File '$LOGFILE' not found."
    echo "============================================================"
    exit 1
fi

if [ ! -s "$LOGFILE" ]; then
    echo "  WARNING: The file '$LOGFILE' is empty."
    echo "  Trying alternative log: /var/log/dpkg.log"
    LOGFILE="/var/log/dpkg.log"
fi

echo "============================================================"
echo "         LOG FILE ANALYZER"
echo "============================================================"
echo ""
echo "  Log File  : $LOGFILE"
echo "  Keyword   : '$KEYWORD'"
echo ""
echo "------------------------------------------------------------"
echo "  MATCHING LINES"
echo "------------------------------------------------------------"
echo ""

while IFS= read -r LINE; do
    LINE_NUM=$((LINE_NUM + 1))

    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))

        if [ $COUNT -le 10 ]; then
            echo "  Line $LINE_NUM: $LINE"
        fi
    fi
done < "$LOGFILE"

echo ""

if [ $COUNT -gt 10 ]; then
    echo "  ... and $((COUNT - 10)) more matching lines"
    echo ""
fi

echo "------------------------------------------------------------"
echo "  LAST 5 MATCHING LINES"
echo "------------------------------------------------------------"
echo ""

grep -i --color=never "$KEYWORD" "$LOGFILE" | tail -5 | while IFS= read -r LASTLINE; do
    echo "  >> $LASTLINE"
done

echo ""
echo "------------------------------------------------------------"
echo "  SUMMARY"
echo "------------------------------------------------------------"
echo "  Total lines in file : $LINE_NUM"
echo "  Keyword searched    : '$KEYWORD'"
echo "  Total matches found : $COUNT"
echo ""

if [ $COUNT -eq 0 ]; then
    echo "  Result: No occurrences found."
elif [ $COUNT -lt 5 ]; then
    echo "  Result: Few occurrences found — system looks healthy."
else
    echo "  Result: Multiple occurrences found — worth checking."
fi

echo "============================================================"
