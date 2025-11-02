#!/bin/bash

# Create a script sysinfo.sh that:
#	•	Prints date/time
#	•	Shows CPU/memory usage
#	•	Shows disk space
#	•	Lists top 5 running processes
#	•	Saves output to a log file

echo "=== LOGGING FEATURE ENABLED ==="

output="system_report_$(date +%F).log"
echo "System report"
echo "Todays date and is $(date)" >> $output
echo "Uptime:" >> $output
uptime >> $output
echo -e "\nMemory:" >> $output
free -h >> $output
echo -e "\nDisk usage:" >> $output
df -h >> $output
echo -e "\nTop 5 processes:" >> $output
ps aux --sort=-%mem | head -6 >> $output

# New test feature 
ping -c 1 8.8.8.8 >/dev/null 2>&1
if [ $? -eq 0 ]; then
  echo "Internet is reachable"
else
  echo "No internet"
fi

echo "Report saved to $output"
# TODO Fix typo
