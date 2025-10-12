#!/bin/bash

# Create a script sysinfo.sh that:
#	•	Prints date/time
#	•	Shows CPU/memory usage
#	•	Shows disk space
#	•	Lists top 5 running processes
#	•	Saves output to a log file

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
echo "Report saved to $output"

