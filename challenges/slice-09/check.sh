#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(find /sys/fs/cgroup/batch.slice -name cgroup.procs -exec cat {} + | sort)
[ "$(echo "$want" | grep -c .)" -ge 5 ] || fail "the services are not all running: gym restart"
[ "$(sort out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not list the processes under batch.slice"
echo right
