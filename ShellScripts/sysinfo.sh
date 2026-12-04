#!/bin/bash
# Author: Keshav Pandat (Roll No: 2601730156)
# Description: System Information Report

echo "====================================================="
echo "Name: Keshav Pandat | Roll No: 2601730156"
echo "Date: $(date)"
echo "====================================================="

echo ""
echo "--- CPU Information ---"
if command -v lscpu >/dev/null 2>&1; then
    lscpu | grep -E "Model name|CPU\(s\):"
else
    CPU_MODEL=$(grep -m 1 "model name" /proc/cpuinfo | cut -d ':' -f2 | sed 's/^ *//')
    CPU_CORES=$(grep -c "processor" /proc/cpuinfo)
    echo "Model name: $CPU_MODEL"
    echo "Logical Cores: $CPU_CORES"
fi

echo ""
echo "--- Memory Usage ---"
if command -v free >/dev/null 2>&1; then
    free -h | awk '/^Mem:/ {print "Total Memory: " $2 " | Used Memory: " $3}'
else
    awk '/MemTotal/ {t=$2/1024/1024} /MemFree/ {f=$2/1024/1024} END {printf "Total Memory: %.2f GB | Used Memory: %.2f GB\n", t, t-f}' /proc/meminfo
fi

echo ""
echo "--- Top 3 Processes ---"
if ps aux --sort=-%cpu >/dev/null 2>&1; then
    ps aux --sort=-%cpu | head -n 4
else
    ps -ef | head -n 1
    ps -ef | tail -n +2 | sort -r | head -n 3
fi

echo ""
echo "====================================================="
echo "Report generated successfully."
echo "====================================================="
