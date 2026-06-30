#!/bin/bash

echo "========================================"
echo "          SYSTEM SETUP CHECK            "
echo "========================================"

echo "Hostname:     $(hostname)"
echo "Current User: $(whoami)"
if [ -f /etc/os-release ]; then
    echo "OS Version:   $(grep 'PRETTY_NAME' /etc/os-release | cut -d'"' -f2)"
else
    echo "OS Version:   $(uname -sr)"
fi
echo "Date:         $(date)"
echo "----------------------------------------"

echo "Checking dependencies..."
for cmd in git python3 pip3 ros2; do
    if command -v "$cmd" &> /dev/null; then
        echo "  - $cmd: [OK]"
    else
        echo "  - $cmd: [MISSING]"
    fi
done
echo "----------------------------------------"

FREE_SPACE=$(df -BG / | awk 'NR==2 {print $4}' | sed 's/G//')

if [ "$FREE_SPACE" -lt 5 ]; then
    echo "Disk Space:   [LOW DISK] (${FREE_SPACE}GB remaining)"
else
    echo "Disk Space:   [OK] (${FREE_SPACE}GB remaining)"
fi

echo "========================================"
echo "         CHECK COMPLETE                 "
echo "========================================"
