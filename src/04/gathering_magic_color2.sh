#!/bin/bash

NC='\033[0m'

echo -e "${column1_font_color}${column1_background}HOSTNAME${NC} = ${column2_font_color}${column2_background}$(hostname)${NC}"
echo -e "${column1_font_color}${column1_background}TIMEZONE${NC} = ${column2_font_color}${column2_background}$(cat /etc/timezone)${NC}"
echo -e "${column1_font_color}${column1_background}USER${NC} = ${column2_font_color}${column2_background}$(whoami)${NC}"
echo -e "${column1_font_color}${column1_background}OS${NC} = ${column2_font_color}${column2_background}$(cat /etc/os-release | head -n 1 | sed 's/^.*=//')${NC}"
echo -e "${column1_font_color}${column1_background}DATE${NC} = ${column2_font_color}${column2_background}$(date '+%d %B %Y %T')${NC}"
echo -e "${column1_font_color}${column1_background}UPTIME${NC} = ${column2_font_color}${column2_background}$(uptime -p)${NC}"
echo -e "${column1_font_color}${column1_background}UPTIME_SEC${NC} = ${column2_font_color}${column2_background}$(cat /proc/uptime | cut -d. -f1)${NC}"
echo -e "${column1_font_color}${column1_background}IP${NC} = ${column2_font_color}${column2_background}$(ip a | grep "inet" | sed -n '3p' | awk '{print $2}' | awk -F '/' '{print $1}')${NC}"
echo -e "${column1_font_color}${column1_background}MASK${NC} = ${column2_font_color}${column2_background}$(ip -4 -o a | awk '{print $4, $6}' | sed -n '2p' | awk '{print $2}') ${NC}"
echo -e "${column1_font_color}${column1_background}GATEWAY${NC} = ${column2_font_color}${column2_background}$(ip -4 route show default | awk '{print $3}')${NC}"
echo -e "${column1_font_color}${column1_background}RAM_TOTAL${NC} = ${column2_font_color}${column2_background}$(cat /proc/meminfo | grep MemTotal | awk '{printf "%.3f GB\n", $2/1024/1024}')${NC}"
echo -e "${column1_font_color}${column1_background}RAM_USED${NC} = ${column2_font_color}${column2_background}$(free -b | awk '/Mem:/{printf "%.3f GB\n", $3/1024/1024/1024}')${NC}"
echo -e "${column1_font_color}${column1_background}RAM_FREE${NC} = ${column2_font_color}${column2_background}$(cat /proc/meminfo | grep MemFree | awk '{printf "%.3f GB\n", $2/1024/1024}')${NC}"
echo -e "${column1_font_color}${column1_background}SPACE_ROOT${NC} = ${column2_font_color}${column2_background}$(df -h / | awk 'NR==2 {print $2}' | awk '{printf "%.2f MB\n", $1}')${NC}"
echo -e "${column1_font_color}${column1_background}SPACE_ROOT_USED${NC} = ${column2_font_color}${column2_background}$(df -h / | awk 'NR==2 {print $3}' | awk '{printf "%.2f MB\n", $1}')${NC}"
echo -e "${column1_font_color}${column1_background}SPACE_ROOT_FREE${NC} = ${column2_font_color}${column2_background}$(df -h / | awk 'NR==2 {print $4}' | awk '{printf "%.2f MB\n", $1}')${NC}"
