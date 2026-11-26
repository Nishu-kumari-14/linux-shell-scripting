#!/bin/bash
# log_report.sh - gives a small report of a log file
# usage: ./log_report.sh sample.log

# check if file name is given
if [ -z "$1" ]; then
    echo "Usage: ./log_report.sh <logfile>"
    exit 1
fi

# check if file exists
if [ ! -f "$1" ]; then
    echo "File $1 not found"
    exit 1
fi

echo "Total requests: $(wc -l < $1)"
echo "404 errors: $(grep -c ' 404 ' $1)"
echo "Top 3 IP addresses:"
awk '{print $1}' $1 | sort | uniq -c | sort -nr | head -3
