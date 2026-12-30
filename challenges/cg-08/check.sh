#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -fx 'sleep 4242') || fail "sleep 4242 is not running anymore"
[ "$pid" = "$(cat /run/job.pid)" ] || fail "sleep 4242 was restarted"
grep -qx '0::/lab' "/proc/$pid/cgroup" || fail "sleep 4242 is in $(cat /proc/$pid/cgroup)"
echo right
