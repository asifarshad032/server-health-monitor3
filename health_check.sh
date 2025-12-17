#!/bin/bash

LOG_DIR="logs"
LOG_FILE="$LOG_DIR/health_$(date +%F).log"

mkdir -p $LOG_DIR

echo "==============================" >> $LOG_FILE
echo "Server Health Check - $(date)" >> $LOG_FILE
echo "==============================" >> $LOG_FILE

echo "CPU Load:" >> $LOG_FILE
uptime >> $LOG_FILE

echo "" >> $LOG_FILE
echo "Memory Usage:" >> $LOG_FILE
free -h >> $LOG_FILE

echo "" >> $LOG_FILE
echo "Disk Usage:" >> $LOG_FILE
df -h >> $LOG_FILE

echo "" >> $LOG_FILE
echo "Top 5 Processes:" >> $LOG_FILE
ps aux --sort=-%mem | head -n 6 >> $LOG_FILE

echo "" >> $LOG_FILE
echo "Health check completed successfully" >> $LOG_FILE

