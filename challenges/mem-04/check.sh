#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

n=$(awk '/^HugePages_Total:/ { print $2 }' /proc/meminfo)
[ "$n" = 16 ] || fail "HugePages_Total is $n, not 16"
echo right
