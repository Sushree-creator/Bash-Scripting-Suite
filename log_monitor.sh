#!/bin/bash
# log_monitor.sh - Monitor system logs for errors or warnings

LOG_FILE="/var/log/syslog"
OUTPUT_FILE="/home/$USER/log_report.txt"

echo "--------------------------------------"
echo "Checking system logs for errors/warnings..."
echo "--------------------------------------"

grep -iE "error|fail|warning" $LOG_FILE | tail -n 20 > "$OUTPUT_FILE"

if [ -s "$OUTPUT_FILE" ]; then
    echo "Recent log issues saved to $OUTPUT_FILE"
else
    echo "No recent errors or warnings found."
fi