#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -qw memory /sys/fs/cgroup/lab/cgroup.subtree_control || fail "lab doesn't hand memory to its children"
pid=$(cat /run/job.pid)
[ "$(cat /proc/$pid/comm 2>/dev/null)" = sleep ] || fail "the process of lab is gone"
grep -q '^0::/lab/' /proc/$pid/cgroup || fail "the process is in $(cat /proc/$pid/cgroup)"
echo right
