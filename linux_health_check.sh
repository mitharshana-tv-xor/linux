#!/bin/bash

echo "========================================="
echo "         LINUX HEALTH CHECK"
echo "========================================="

# Hostname
echo
echo "Hostname:"
hostname

# OS Version
echo
echo "OS Version:"
grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"'

# Kernel Version
echo
echo "Kernel Version:"
uname -r

# CPU Usage
echo
echo "CPU Usage:"
top -bn1 | grep "Cpu(s)"

# Memory Usage
echo
echo "Memory Usage:"
free -h

# Disk Usage
echo
echo "Disk Usage:"
df -h

# Top 5 Processes
echo
echo "Top 5 Processes by CPU Usage:"
ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -6

# Mounted Filesystems
echo
echo "Mounted Filesystems:"
mount | column -t

# IP Address
echo
echo "IP Address:"
hostname -I

# Uptime
echo
echo "System Uptime:"
uptime -p

echo
echo "========================================="
echo "      HEALTH CHECK COMPLETED"
echo "========================================="
