#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Ashish Pancheshwar
# Course: Open Source Software | Chosen Software: Python
# Purpose: Checks if a FOSS package is installed, shows its
#          version and license, and prints a philosophy note
# ============================================================

# --- Package to inspect (our chosen software) ---
PACKAGE="python3"

echo "============================================================"
echo "         FOSS PACKAGE INSPECTOR"
echo "============================================================"
echo ""
echo "  Inspecting package: $PACKAGE"
echo ""

# --- Check if the package is installed using dpkg ---
if dpkg -s $PACKAGE &>/dev/null; then
    echo "  [STATUS] $PACKAGE is INSTALLED on this system."
    echo ""

    VERSION=$(dpkg -s $PACKAGE | grep -E '^Version' | awk '{print $2}')
    echo "  Version         : $VERSION"

    COPYRIGHT_FILE="/usr/share/doc/${PACKAGE}/copyright"
    if [ -f "$COPYRIGHT_FILE" ]; then
        LICENSE_LINE=$(grep -i "license" "$COPYRIGHT_FILE" | head -1)
        echo "  License Info    : $LICENSE_LINE"
    else
        echo "  License         : PSF License (Python Software Foundation)"
    fi

    BINARY_PATH=$(which python3)
    echo "  Binary Location : $BINARY_PATH"

    PY_VERSION=$(python3 --version 2>&1)
    echo "  Python Reports  : $PY_VERSION"

else
    echo "  [STATUS] $PACKAGE is NOT installed on this system."
    echo "  To install it, run: sudo apt install python3 -y"
fi

echo ""
echo "------------------------------------------------------------"
echo "  PHILOSOPHY NOTES — FOSS PACKAGES"
echo "------------------------------------------------------------"
echo ""

case $PACKAGE in
    python3)
        echo "  Python: A language built by community for community."
        echo "  Guido van Rossum shared it freely so everyone could code."
        ;;
    httpd | apache2)
        echo "  Apache: The web server that helped build the open internet."
        ;;
    mysql-server)
        echo "  MySQL: Open source at the heart of millions of apps."
        ;;
    firefox)
        echo "  Firefox: A browser made to keep the web open and free."
        ;;
    git)
        echo "  Git: Built when proprietary tools failed developers."
        ;;
    *)
        echo "  $PACKAGE: An open source tool helping the software world."
        ;;
esac

echo ""
echo "============================================================"
