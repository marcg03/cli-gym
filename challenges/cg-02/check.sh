#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(cat /proc/$(systemctl show -p MainPID --value worker)/cgroup)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold worker's cgroup"
echo right
