#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
v=$(cat out.txt 2>/dev/null)
[[ $v =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}[+-][0-9]{2}:[0-9]{2}$ ]] || fail "out.txt holds '$v', not like 2026-01-31T14:05:09+00:00"
d=$(( $(date +%s) - $(date -d "$v" +%s) ))
[ "${d#-}" -lt 600 ] || fail "$v is not the current time"
echo right
