#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -fx "sleep 1000" | head -1)
[ -n "$pid" ] || fail "no sleep 1000 is running"

[ "$(hostname)" != box ] || fail "the machine itself was renamed"
[ "$(nsenter -t "$pid" -u hostname)" = box ] || fail "sleep 1000's hostname is not box"
echo right
