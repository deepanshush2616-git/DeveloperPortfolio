#!/usr/bin/env bash
# Author: Deepanshu Sharma (2601630029)
set -e
export LC_ALL=C
printf 'System Information Report | Deepanshu Sharma | 2601630029 | %s\n' "$(date '+%Y-%m-%d %H:%M:%S %Z')"
printf '%s\n' '------------------------------------------------------------'
lscpu | awk -F: '/^Model name:|^CPU\(s\):|^Core\(s\) per socket:|^Socket\(s\):/ {print $0}'
free -h | awk '/^Mem:/ {printf "Total memory: %s\nUsed memory: %s\n", $2, $3}'
printf '\nTop 3 processes by CPU usage:\n'
printf '%-8s %-8s %-8s %s\n' PID '%CPU' '%MEM' COMMAND
ps -eo pid,pcpu,pmem,comm --no-headers | sort -k2,2nr | head -n 3
printf '\nReport generated successfully.\n'
