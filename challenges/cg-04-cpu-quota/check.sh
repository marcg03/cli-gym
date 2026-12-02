#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

q=$(cat /sys/fs/cgroup/system.slice/worker.service/cpu.max)
[ "$q" = "20000 100000" ] || fail "worker's cpu.max is $q, not 20000 100000"
echo right
