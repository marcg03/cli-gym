#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(podman inspect -f '{{.State.Pid}}' web)
got=$(cat out.txt 2>/dev/null)
[ -n "$got" ] && [ -d "$got" ] || fail "out.txt does not hold the path of a folder"
case $got in /sys/fs/cgroup/*) ;; *) fail "the path should start with /sys/fs/cgroup/" ;; esac
grep -qx "$pid" "${got%/}/cgroup.procs" || fail "web's main process is not in that folder's cgroup.procs"
echo right
