#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
got=$(cat out.txt 2>/dev/null); now=$(ps -o etimes= -p "$(pgrep -f "worker 4242")" | tr -d " ")
[ -n "$got" ] && [ "$got" -le "$now" ] && [ "$got" -ge $((now - 600)) ] || fail "out.txt holds: $got"
echo right
