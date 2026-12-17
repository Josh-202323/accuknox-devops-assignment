#!/bin/bash

echo "================================"
echo "      SYSTEM HEALTH REPORT"
echo "================================"

echo ""
echo "Date: $(date)"

echo ""
echo "CPU Usage:"
top -bn1 | grep "Cpu(s)" || echo "CPU information unavailable"

echo ""
echo "Memory Usage:"
free -h

echo ""
echo "Disk Usage:"
df -h /

echo ""
echo "System Uptime:"
uptime

echo ""
echo "================================"
echo "     HEALTH CHECK COMPLETED"
echo "================================"