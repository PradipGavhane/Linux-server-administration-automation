#!/bin/bash

echo "===== LINUX SERVER MONITORING ====="
echo "Date: $(date)"
echo "Hostname: $(hostname)"

echo ""
echo "===== SYSTEM UPTIME ====="
uptime

echo ""
echo "===== MEMORY USAGE ====="
free -h

echo ""
echo "===== DISK USAGE ====="
df -h /

echo ""
echo "===== CPU INFORMATION ====="
nproc

echo ""
echo "===== TOP 5 PROCESSES ====="
ps aux --sort=-%cpu | head -6

echo ""
echo "===== MONITORING COMPLETED ====="
