#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -n -x pool) || fail "./pool is not running"
[ "$(cat out.txt 2>/dev/null)" = "$(ls /proc/$pid/task | wc -l)" ] || fail "out.txt does not hold its thread count"
echo right
