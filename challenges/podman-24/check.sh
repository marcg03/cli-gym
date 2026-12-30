#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(su - alice -c "podman inspect -f '{{.State.Pid}}' pinned" 2>/dev/null)
[ "${pid:-0}" -gt 0 ] || fail "alice has no running container pinned"
g=$(sed -n 's/^0:://p' /proc/$pid/cgroup)
case $g in /user.slice/user-1000.slice/*) ;; *) fail "pinned does not run below alice's slice, but in $g" ;; esac
[ "$(cat /sys/fs/cgroup$g/cpuset.cpus 2>/dev/null)" = 0 ] || fail "pinned is not tied to CPU 0"
echo right
