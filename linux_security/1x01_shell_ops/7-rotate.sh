#!/bin/bash

if [ ! -d "$1" ]; then
    exit 1
fi

mkdir -p "$1/backups"

for file in "$1"/*.log; do
    [ -e "$file" ] || continue
    size=$(stat -c%s "$file")
    if [ "$size" -gt 1024 ]; then
        mv "$file" "$1/backups/" && gzip "$1/backups/$(basename "$file")"
    else
        echo "Skipping small file: $(basename "$file")"
    fi
done
