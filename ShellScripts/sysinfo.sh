#!/usr/bin/env bash
# Author: Aaditya Gupta
set -eu

name="Aaditya Gupta"
roll="2601010303"

cpu_model="$(lscpu | awk -F: '/Model name:/ {sub(/^[ \t]+/, "", $2); print $2; exit}')"
cores="$(lscpu | awk -F: '
  /Core\(s\) per socket:/ {gsub(/[[:space:]]/, "", $2); per_socket=$2}
  /Socket\(s\):/ {gsub(/[[:space:]]/, "", $2); sockets=$2}
  END {if (per_socket && sockets) print per_socket*sockets; else print "Unknown"}
')"
memory="$(free -h | awk '/^Mem:/ {printf "Total: %s, Used: %s", $2, $3}')"

printf 'System Report | Name: %s | Roll: %s | Date: %s\n' \
  "$name" "$roll" "$(date '+%Y-%m-%d')"
printf 'CPU: %s (%s cores)\n' "${cpu_model:-Unknown}" "$cores"
printf 'Memory: %s\n\n' "${memory:-Unknown}"
printf 'Top 3 processes by CPU usage:\n'
printf 'PID COMMAND CPU%%\n'
ps -eo pid,comm,%cpu --no-headers | sort -k3,3nr | head -n 3
printf '\nReport generated successfully.\n'
