#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt 2>/dev/null)" = "$(ps -eo stat=,ppid= | awk '$1 ~ /^Z/ {print $2; exit}')" ] && [ -s out.txt ] || fail "out.txt holds: $(cat out.txt)"
echo right
