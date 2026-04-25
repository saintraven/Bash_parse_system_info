#!/bin/bash

path=$1
start_time=$(date '+%S')

top5_d=$(du -h ${path} | sort -hr | head -5 | awk '{printf "%2d - %s/, %s\n", NR, $2, $1}')
top10_f=$(find ${path} -type f -exec du -h {} + | sort -nr | head -10 | awk '{printf "%2d - %s/, %s\n", NR, $2, $1}')

file_type=$(find ${path} -type f -exec du -h {} + | sort -nr | head -10 | awk -F'.' '{print $3}')
file_hash=$(find ${path} -type f -executable -exec du -h {} + | sort -nr | head -10 | awk '{print $2}' | xargs -I {} md5sum {} | awk '{print $1}')

combined=$(paste <(echo "$top10_f") <(echo "$file_type" | cut -f3) | column -t -s $'\t')
combined_2=$(paste <(find ${path} -type f -executable -exec du -h {} + | sort -nr | head -10 | awk '{printf "%2d - %s/, %s\n", NR, $2, $1}') <(echo "$file_hash") | column -t -s $'\t')



total_conf=$(find "$path" -type f -name "*.conf" | wc -l)
total_txt=$(find "$path" -type f -name "*.txt" | wc -l)
total_exe=$(find "$path" -type f -executable | wc -l)
total_log=$(find "$path" -type f -name "*.log" | wc -l)
total_arc=$(find "$path" -type f \( -name "*.zip" -o -name "*.7z" -o -name "*.tar" -o -name "*.rar" -o -name "*.gz" \) | wc -l)
total_symlink=$(find "$path" -type l | wc -l)

end_time=$(date '+%S')
duration=$((end_time - start_time))
