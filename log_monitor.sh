#!/bin/bash

LOGFILE="/var/log/syslog"

echo "=================================="
echo "LOG MONITORING REPORT"
echo "=================================="

echo "Checking log file: $LOGFILE"
echo

grep -iE "error|failed|critical|warning" "$LOGFILE"

echo
echo "Log monitoring completed."
