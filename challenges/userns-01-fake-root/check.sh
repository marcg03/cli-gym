#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -fx "sleep 1000" | head -1)
[ -n "$pid" ] || fail "no sleep 1000 is running"

[ "$(ps -o user= -p "$pid")" = alice ] || fail "sleep 1000 does not run as alice"
read -r inside outside count < /proc/$pid/uid_map
[ "$inside $outside" = "0 $(id -u alice)" ] || fail "alice is not root in sleep's user namespace"
echo right
