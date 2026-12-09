#!/bin/bash

echo "================================="
echo "      SYSTEM INFORMATION"
echo "================================="

echo
echo "OS Details:"
cat /etc/os-release | grep PRETTY_NAME

echo
echo "RAM Statistics (Free Memory):"
free -h

echo
echo "Mounted Disks:"
df -h
