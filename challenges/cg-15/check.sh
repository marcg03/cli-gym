#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ ! -e /sys/fs/cgroup/lab ] || fail "these groups are left: $(cd /sys/fs/cgroup && find lab -type d | tr '\n' ' ')"
echo right
