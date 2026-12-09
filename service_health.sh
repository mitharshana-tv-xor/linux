#!/bin/bash

read -p "Enter service name: " SERVICE

echo "Checking $SERVICE service..."

if systemctl is-active --quiet "$SERVICE"
then
    echo "$SERVICE is RUNNING"
else
    echo "$SERVICE is DOWN"

    echo "Restarting service..."

    sudo systemctl restart "$SERVICE"

    if systemctl is-active --quiet "$SERVICE"
    then
        echo "$SERVICE restarted successfully."
    else
        echo "Failed to restart $SERVICE."
    fi
fi
