#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f /sys/fs/cgroup/lab/cgroup.procs ] || fail "there is no cgroup lab at the top of the tree"
echo right
