#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

p=$(pgrep -fx 'sleep 4242') || fail "sleep 4242 is not running anymore"
[ "$p" = "$(cat /run/server.pid)" ] || fail "sleep 4242 was restarted"
l=$(awk '/^Max open files/ { print $4, $5 }' /proc/$p/limits)
[ "$l" = "5000 5000" ] || fail "its soft and hard limits are $l"
echo right
