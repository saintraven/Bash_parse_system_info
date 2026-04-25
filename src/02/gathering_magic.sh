#!/bin/bash

echo "HOSTNAME =" $(hostname) > tmp.txt
echo "TIMEZONE =" $(cat /etc/timezone) >> tmp.txt
echo "USER =" $(whoami) >> tmp.txt
echo "OS =" $(cat /etc/os-release | head -n 1 | sed 's/^.*=//') >> tmp.txt
echo "DATE =" $(date '+%d %B %Y %T') >> tmp.txt
echo "UPTIME =" $(uptime -p) >> tmp.txt
echo "UPTIME_SEC =" $(cat /proc/uptime | cut -d. -f1) >> tmp.txt
echo -e "IP =" $(ip a | grep "inet" | sed -n '3p' | awk '{print $2}' | awk -F '/' '{print $1}') >> tmp.txt
echo "MASK =" $(ip -4 -o a | awk '{print $4, $6}' | sed -n '2p' | awk '{print $2}') >> tmp.txt
echo "GATEWAY =" $(ip -4 route show default | awk '{print $3}' ) >> tmp.txt
echo "RAM_TOTAL =" $(cat /proc/meminfo | grep MemTotal | awk '{printf "%.3f GB\n", $2/1024/1024}') >> tmp.txt
echo "RAM_USED =" $(free -b | awk '/Mem:/{printf "%.3f GB\n", $3/1024/1024/1024}') >> tmp.txt
echo "RAM_FREE =" $(cat /proc/meminfo | grep MemFree | awk '{printf "%.3f GB\n", $2/1024/1024}') >> tmp.txt
echo "SPACE_ROOT =" $(df -h / | awk 'NR==2 {print $2}' | awk '{printf "%.2f MB\n", $1}') >> tmp.txt
echo "SPACE_ROOT_USED =" $(df -h /root | awk 'NR==2 {print $3}' | awk '{printf "%.2f MB\n", $1}') >> tmp.txt
echo "SPACE_ROOT_FREE =" $(df -h /root | awk 'NR==2 {print $4}' | awk '{printf "%.2f MB\n", $1}') >> tmp.txt

cat tmp.txt
