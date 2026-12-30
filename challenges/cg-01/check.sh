#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(sort /sys/fs/cgroup/system.slice/worker.service/cgroup.procs)
[ "$(echo "$want" | grep -c .)" = 4 ] || fail "worker does not have its 4 processes: gym restart"
[ "$(sort out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not list worker's processes"
echo right
