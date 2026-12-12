#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(ps -eo pid= --sort=-rss | head -1 | tr -d ' ')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the PID using the most memory"
echo right
