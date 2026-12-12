#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(cat job.pid 2>/dev/null)
[ -n "$pid" ] && [ -d /proc/$pid ] || fail "./job is not running"
ign=$(awk '/^SigIgn/ { print $2 }' /proc/$pid/status)
sid=$(ps -o sid= -p $pid | tr -d ' ')
[ $(( 0x$ign & 1 )) = 1 ] || [ "$sid" = "$pid" ] || fail "a hangup would still kill it"
echo right
