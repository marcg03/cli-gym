#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -n -x sleep) || fail "./farm is not running"
[ "$(cat out.txt 2>/dev/null)" = "$(ps -o pgid= -p $pid | tr -d ' ')" ] || fail "out.txt does not hold the workers' process group"
echo right
