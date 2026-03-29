#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Ashish Pancheshwar
# Course: Open Source Software | Chosen Software: Python
# Purpose: Loops through key system directories and reports
#          permissions, ownership, and disk usage
# ============================================================

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib")

echo "============================================================"
echo "         DISK AND PERMISSION AUDITOR"
echo "============================================================"
echo ""
echo "  Auditing key Linux system directories..."
echo ""
printf "  %-20s %-25s %-10s\n" "DIRECTORY" "PERMISSIONS (type user group)" "SIZE"
echo "  --------------------------------------------------------------------"

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "  %-20s %-25s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        printf "  %-20s %s\n" "$DIR" "[does not exist on this system]"
    fi
done

echo ""
echo "------------------------------------------------------------"
echo "  PYTHON-SPECIFIC DIRECTORY AUDIT"
echo "------------------------------------------------------------"
echo ""

PYTHON_DIRS=(
    "/usr/bin/python3"
    "/usr/lib/python3"
    "/usr/lib/python3.12"
    "/usr/lib/python3/dist-packages"
)

for PDIR in "${PYTHON_DIRS[@]}"; do
    if [ -f "$PDIR" ]; then
        PERMS=$(ls -lh "$PDIR" | awk '{print $1, $3, $4}')
        SIZE=$(ls -lh "$PDIR" | awk '{print $5}')
        printf "  %-40s %-25s %-10s\n" "$PDIR" "$PERMS" "$SIZE"
    elif [ -d "$PDIR" ]; then
        PERMS=$(ls -ld "$PDIR" | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$PDIR" 2>/dev/null | cut -f1)
        printf "  %-40s %-25s %-10s\n" "$PDIR" "$PERMS" "$SIZE"
    else
        printf "  %-40s %s\n" "$PDIR" "[not found]"
    fi
done

echo ""
echo "------------------------------------------------------------"
echo "  SECURITY NOTE"
echo "------------------------------------------------------------"
echo "  All Python system files are owned by root."
echo "  Regular users can read and execute but cannot modify them."
echo "============================================================"
