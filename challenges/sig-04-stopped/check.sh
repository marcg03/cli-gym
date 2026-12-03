#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(cat worker.pid 2>/dev/null)
[ -n "$pid" ] && [ -d /proc/$pid ] || fail "./worker is not running"
[ "$(ps -o stat= -p $pid | cut -c1)" = T ] && fail "it is still stopped"
true
echo right
