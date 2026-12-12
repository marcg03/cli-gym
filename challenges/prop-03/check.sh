#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -f "^sleep 1000" | tail -1)
[ -n "$pid" ] || fail "no sleep 1000 is running"

line=$(awk '$5 == "/"' /proc/$pid/mountinfo)
echo "$line" | grep -q 'master:' || fail "sleep 1000's / does not receive the machine's mounts"
echo "$line" | grep -q 'shared:' && fail "sleep 1000's / still sends its mounts back"
[ "$(readlink /proc/$pid/ns/mnt)" != "$(readlink /proc/1/ns/mnt)" ] || fail "sleep 1000 shares the machine's mount namespace"
true
echo right
