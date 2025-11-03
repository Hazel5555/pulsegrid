#!/bin/bash
# © 2025 Henry Addo — All Rights Reserved
# Viewing for recruitment and evaluation purposes is permitted.
# Unauthorized copying or reuse of this software is strictly prohibited.
LOG="/opt/pulsegrid/log/readings.log"
ALERTS="/opt/pulsegrid/log/alerts.log"

# simulate senseor and CPU data
SENSOR=$((RANDOM%100))   
LOAD=$(awk '{print int($(NF -2))}' /proc/loadavg) 

# write readings to log 
echo "$(date +%F\ %T) sensor=$SENSOR load=$LOAD" >> "$LOG" 

# add alerts if values too High 
[ "$SENSOR" -gt 80 ] && echo "$(date +%F\ %T) ALERT: sensor=$SENSOR" >> "$ALERTS"
[ "$LOAD" -gt 5 ] && echo "$(date +%F\ %T) ALERT: load=$LOAD" >> "$ALERTS"
exit 0 
