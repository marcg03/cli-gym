#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

m=$(cat /sys/fs/cgroup/lab/pids.max)
[ "$m" = 20 ] || fail "lab may hold $m processes"
echo right
