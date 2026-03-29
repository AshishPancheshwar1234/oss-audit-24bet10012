#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: Ashish Pancheshwar | Course: Open Source Software
# Purpose: Displays system info as a welcome/identity screen
# ============================================================

# --- Variables ---
STUDENT_NAME="Ashish Pancheshwar"
SOFTWARE_CHOICE="Python"
LICENSE_NAME="PSF License (Python Software Foundation License)"

# --- Collecting system information ---
DISTRO=$(lsb_release -d 2>/dev/null | cut -f2)
KERNEL=$(uname -r)
USER_NAME=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime -p)
CURRENT_DATE=$(date '+%d %B %Y')
CURRENT_TIME=$(date '+%H:%M:%S')

# --- Display ---
echo "============================================================"
echo "       OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT"
echo "============================================================"
echo ""
echo "  Student Name    : $STUDENT_NAME"
echo "  Chosen Software : $SOFTWARE_CHOICE"
echo ""
echo "------------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "------------------------------------------------------------"
echo "  Linux Distro    : $DISTRO"
echo "  Kernel Version  : $KERNEL"
echo "  Logged In User  : $USER_NAME"
echo "  Home Directory  : $HOME_DIR"
echo "  System Uptime   : $UPTIME"
echo "  Date            : $CURRENT_DATE"
echo "  Time            : $CURRENT_TIME"
echo ""
echo "------------------------------------------------------------"
echo "  OPEN SOURCE LICENSE INFO"
echo "------------------------------------------------------------"
echo "  This OS (Ubuntu) is licensed under:"
echo "  GNU General Public License (GPL)"
echo ""
echo "  Our chosen software Python is licensed under:"
echo "  $LICENSE_NAME"
echo ""
echo "============================================================"
echo "  Audit prepared by: $STUDENT_NAME"
echo "============================================================"
