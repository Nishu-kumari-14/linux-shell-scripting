#!/bin/bash
cd "$(dirname "$0")" || exit 1
# sysinfo.sh - shows basic system information
# saves the output in a file named with today's date

FILE="sysinfo_$(date +%Y-%m-%d).txt"

{
echo "Hostname: $(hostname)"
echo "Date and time: $(date)"
echo "Logged in user: $(whoami)"
echo ""
echo "Disk usage of /:"
df -h /
echo ""
echo "Memory usage:"
free -h
echo ""
echo "Top 5 processes by memory:"
ps aux --sort=-%mem | head -6
} | tee -a $FILE

echo ""
echo "Output saved in $FILE"
