#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(cat /sys/fs/cgroup/system.slice/worker.service/memory.max)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold worker's memory.max"
echo right
