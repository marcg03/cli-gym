#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -fx "sleep 1000" | head -1)
[ -n "$pid" ] || fail "no sleep 1000 is running"

[ "$(awk '/^NSpid/ { print $NF }' /proc/$pid/status)" = 1 ] || fail "sleep 1000 is not PID 1 of its namespace"
echo right
