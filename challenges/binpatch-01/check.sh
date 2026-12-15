#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(a=$((16#$(nm gate | awk '$3 == "check_license" {print $1}')))
readelf -lW gate | awk '$1 == "LOAD" {print $2, $3, $5}' | while read -r off va sz; do
    if [ $a -ge $((va)) ] && [ $a -lt $((va + sz)) ]; then printf '0x%x\n' $((a - va + off)); fi
done)

[ "$(( $(cat out.txt) ))" = "$((want))" ] 2>/dev/null || fail "out.txt holds: $(cat out.txt)"
echo right
