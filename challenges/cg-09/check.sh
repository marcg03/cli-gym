#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for n in 1001 1002 1003; do
  pids=$(pgrep -fx "sleep $n") || fail "sleep $n is not running: run ./start.sh"
  for p in $pids; do
    grep -qx '0::/lab' "/proc/$p/cgroup" || fail "sleep $n (PID $p) is in $(cat /proc/$p/cgroup); pkill sleep to try again"
  done
done
echo right
