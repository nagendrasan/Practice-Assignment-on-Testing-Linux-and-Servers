#!/bin/bash

#Author: Nagendra

touch monitoring.log
LOGFILE="monitoring.log"
echo "=======Disk Usage ========" >> $LOGFILE

df -h >> $LOGFILE

du -sh /home >> $LOGFILE

nmon  -c 1 -s 5 -F nmon_output.csv

sleep 5

# Extract CPU usage
echo "===== NMON CPU Usage =====" >> $LOGFILE
grep '^CPU' nmon_output.csv >> $LOGFILE

# Extract Memory usage
echo "===== NMON MEMORY Usage =====" >> $LOGFILE
grep '^MEM' nmon_output.csv >> $LOGFILE

# Extract Process usage
echo "===== NMON Process Usage =====" >> $LOGFILE
grep '^PROC' nmon_output.csv >> $LOGFILE


