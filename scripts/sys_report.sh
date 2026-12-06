#!/bin/bash
# Prints a short system report

host=$(hostname)
today=$(date +%F)

echo "Hostname: $host"
echo "Date: $today"
echo "Current user: $(whoami)"
echo "Disk usage of /:"
df -h /
