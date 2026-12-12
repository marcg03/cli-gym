#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -fx 'sleep 1000' | head -1)
[ -n "$pid" ] || fail "no sleep 1000 is running"
[ "$(readlink /proc/$pid/ns/net)" != "$(readlink /proc/1/ns/net)" ] || fail "sleep 1000 shares the host's network namespace"
echo right
