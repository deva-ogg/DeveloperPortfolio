#!/usr/bin/env bash
# Author: Devanshu Bhargava (Roll No. 2601730273)

set -euo pipefail

if [[ $# -ne 1 ]]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

source_folder=$1
if [[ ! -d "$source_folder" ]]; then
    echo "Error: folder does not exist: $source_folder"
    exit 1
fi

backup_directory="$HOME/DeveloperPortfolio_Backups"
timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
archive_name="backup_${timestamp}.tar.gz"
archive_path="$backup_directory/$archive_name"

mkdir -p "$backup_directory"
tar -czf "$archive_path" -C "$(dirname "$source_folder")" "$(basename "$source_folder")"
archive_size=$(du -h "$archive_path" | awk '{print $1}')

printf 'Backup created successfully: %s\n' "$archive_path"
printf 'Backup size: %s\n' "$archive_size"
printf '%s | SUCCESS | %s | %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$source_folder" "$archive_name" >> "$backup_directory/backup.log"

