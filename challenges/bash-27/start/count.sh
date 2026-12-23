#!/usr/bin/env bash
total=0
grep -c . logs/*.log | while IFS=: read -r f n; do
    total=$((total + n))
done
echo "total $total"
