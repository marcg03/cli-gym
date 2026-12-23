#!/usr/bin/env bash
count=0
for f in incoming/*.csv; do
    count=$((count + 1))
done
echo "$count files"
