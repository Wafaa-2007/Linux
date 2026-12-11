#!/bin/bash

BASE_DIR="/opt/TechNova"

echo "TechNova System Monitor"

echo ""
echo "1. System Information"
hostname
uname -a
uptime

echo ""
echo "2. Current Date and Time"
date

echo ""
echo "3. Logged-in Users"
who

echo ""
echo "4. Running Processes (top 5 by CPU)"
ps aux --sort=-%cpu | head -n 6

echo ""
echo "5. Memory Usage"
free -h

echo ""
echo "6. Disk Usage"
df -h

echo ""
echo "7. Company Directory Usage"
if [ -d "$BASE_DIR" ]; then
    du -sh "$BASE_DIR" 2>/dev/null
    echo ""
    echo "Per-department usage (largest first):"
    du -sh "$BASE_DIR"/* 2>/dev/null | sort -rh
else
    echo "$BASE_DIR not found. Run Setup_company.sh first."
fi

echo ""
echo "Monitoring completed successfully."
