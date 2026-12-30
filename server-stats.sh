#!/bin/bash

total_memory=$(free -m | grep Mem | tr -s ' ' | cut -d ' ' -f 2)
free_memory=$(free -m | grep Mem | tr -s ' ' | cut -d ' ' -f 4)
used_memory=$(free -m | grep Mem | tr -s ' ' | cut -d ' ' -f 3)
memory_percentage=$(( $used_memory * 100 / $total_memory ))
free_percentage=$(( $free_memory * 100 / $total_memory ))
available_memory=$(free -m | grep Mem | tr -s ' ' | cut -d ' ' -f 7)

#-----Disk usage--------------------------------------------

total_size=$(df -h / | tail -n 1 | tr -s ' ' | cut -d ' ' -f 2)

size_used=$(df -h / | tail -n 1 | tr -s ' ' | cut -d ' ' -f 3)

size_available=$(df -h / | tail -n 1 | tr -s ' ' | cut -d ' ' -f 4)

size_used_percent=$(df -h / | tail -n 1 | tr -s ' ' | cut -d ' ' -f 5)
#___________________CPU Usage______________________________________________________________________________

idle=$(top -bn1 | grep "Cpu(s)" | cut -d ',' -f 4 | tr -d ' ' | cut -d '.' -f 1)

cpu_used=$(( 100 - $idle ))

#____________________TOP % process: CPU____________________________________________________________

cpu_top_process=$(ps -eo pid,user,%cpu,comm --sort=-%cpu | head -n 6)
#_________________________________Memomry usage________________________

disk_top_process=$(ps -eo pid,user,%mem,comm --sort=-%mem | head -n 6)

#___________________User and machine uptime______________________________________________________

user=$(whoami)
uptime=$(uptime | cut -d ' ' -f 1-5 | tr ',' '\t')
echo "User: $user"

echo

echo "Uptime: $uptime"

echo

echo "total memory:" "$total_memory MB"

echo

echo "Available memory: $available_memory MB"

echo

echo "Free memory:" "$free_memory MB"

echo

echo "used_memory:" "$used_memory MB"

echo

echo  "Used: $memory_percentage%"

echo

echo "Free: $free_percentage%"

echo

echo "Total size: $total_size"

echo

echo "Size used: $size_used"

echo

echo "Available: $size_available"

echo

echo "Percentage used: $size_used_percent"

echo

echo "Cpu Used: $cpu_used%"

echo

echo "Top 5 processes by CPU usage"
echo "$cpu_top_process"

echo

echo "Top 5 processes by MEM usage"
echo "$disk_top_process"


















