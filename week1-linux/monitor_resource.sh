#!/bin/bash

diskThreshold=80
ramThreshold=80
logFile="$HOME/devops-roadmap/week1-linux/system-health.log"
timeStamp=$(date "+%Y-%m-%d %H:%M:%S")

diskUsage=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
ramUsage=$(free | awk '/Mem:/ {printf("%.0f", $3/$2 * 100)}')

if [ "$diskUsage" -gt "$diskThreshold" ] || [ "$ramUsage" -gt "$ramThreshold" ]; then
    echo "[$timeStamp] WARNING - High resource usage: Disk: ${diskUsage}%, RAM: ${ramUsage}%" | tee -a "$logFile"
else
    echo "[$timeStamp] System healthy: Disk: ${diskUsage}%, RAM: ${ramUsage}%" | tee -a "$logFile"
fi



