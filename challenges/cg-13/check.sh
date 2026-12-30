#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(grep -c . /sys/fs/cgroup/lab/cgroup.procs)" = 3 ] || fail "lab should still hold its 3 processes"
grep -qx 'frozen 1' /sys/fs/cgroup/lab/cgroup.events || fail "lab is not paused"
echo right
