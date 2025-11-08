#!/bin/bash
# system_update.sh - Update and upgrade the system packages automatically

echo "--------------------------------------"
echo "Starting system update and upgrade..."
echo "--------------------------------------"

sudo apt update && sudo apt upgrade -y

if [ $? -eq 0 ]; then
    echo "System updated successfully on $(date)" | tee -a /var/log/system_update.log
    echo "Log file updated at /var/log/system_update.log"
else
    echo "System update failed!"
fi