#!/usr/bin/env bash
# Author: Deepanshu Sharma (2601630029)
set -e
if [ "$#" -ne 1 ]; then
    echo 'Usage: ./backup.sh <folder>'
    exit 1
fi
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist: $1" >&2
    exit 1
fi
source_dir=$(realpath -- "$1")
backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"
timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
filename="backup_${timestamp}.tar.gz"
archive="$backup_dir/$filename"
if [ -e "$archive" ]; then
    echo 'Error: An archive already exists for this second; retry.' >&2
    printf '%s | FAILED | %s already exists\n' "$timestamp" "$filename" >> "$backup_dir/backup.log"
    exit 1
fi
case "$backup_dir/" in
    "$source_dir/"*|"//"*) echo 'Error: Backup destination is inside source folder.' >&2; exit 1 ;;
esac
if tar -czf "$archive" -C "$(dirname "$source_dir")" -- "$(basename "$source_dir")"; then
    size=$(du -h "$archive" | awk '{print $1}')
    printf 'Backup successful: %s | Size: %s\n' "$filename" "$size"
    printf '%s | SUCCESS | %s | %s\n' "$timestamp" "$filename" "$size" >> "$backup_dir/backup.log"
else
    rm -f -- "$archive"
    printf '%s | FAILED | %s\n' "$timestamp" "$filename" >> "$backup_dir/backup.log"
    echo 'Error: Backup failed.' >&2
    exit 1
fi
