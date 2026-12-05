#!/usr/bin/env bash
# Author: Aaditya Gupta
set -euo pipefail

if [[ $# -ne 1 ]]; then
  printf 'Usage: ./backup.sh <folder>\n' >&2
  exit 1
fi

source_folder="$1"
if [[ ! -d "$source_folder" ]]; then
  printf 'Error: folder does not exist: %s\n' "$source_folder" >&2
  exit 1
fi

source_folder="$(realpath "$source_folder")"
backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

timestamp="$(date '+%Y-%m-%d_%H-%M-%S')"
filename="backup_${timestamp}.tar.gz"
archive="$backup_dir/$filename"

if tar -czf "$archive" -C "$(dirname "$source_folder")" "$(basename "$source_folder")"; then
  size="$(du -h "$archive" | awk '{print $1}')"
  printf 'Backup created successfully: %s (Size: %s)\n' "$filename" "$size"
  printf '%s SUCCESS %s size=%s\n' "$timestamp" "$filename" "$size" \
    >> "$backup_dir/backup.log"
else
  printf '%s FAILED %s\n' "$timestamp" "$filename" \
    >> "$backup_dir/backup.log"
  exit 1
fi
