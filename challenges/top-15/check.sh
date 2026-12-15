#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
top -b -n 1 -w 512 > /tmp/.top-now 2>&1 || fail "top did not run: $(head -1 /tmp/.top-now)"
grep -q '%MEM' /tmp/.top-now || fail "still no %MEM column"
echo right
