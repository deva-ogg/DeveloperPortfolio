#!/usr/bin/env bash
# Author: Devanshu Bhargava (Roll No. 2601730273)

set -euo pipefail

name="Devanshu Bhargava"
roll_number="2601730273"
cpu_model=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
cpu_cores=$(nproc)
read -r memory_total memory_used < <(free -h | awk '/^Mem:/ {print $2, $3}')

printf '%s\n' '============================================================'
printf 'System Information Report — %s | Roll No. %s | %s\n' "$name" "$roll_number" "$(date '+%d %B %Y')"
printf '%s\n' '============================================================'
printf 'CPU Model       : %s\n' "$cpu_model"
printf 'CPU Cores       : %s\n' "$cpu_cores"
printf 'Memory Total    : %s\n' "$memory_total"
printf 'Memory Used     : %s\n' "$memory_used"
printf '\nTop 3 Processes by CPU Usage\n'
printf '%s\n' '----------------------------'
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 4
printf '%s\n' '============================================================'
printf '%s\n' 'Report generated successfully.'

