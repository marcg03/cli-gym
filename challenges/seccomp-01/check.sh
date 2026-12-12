#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(systemctl show -p MainPID --value worker)
want=$(awk '/^Seccomp:/ { print $2 }' /proc/$pid/status)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold worker's seccomp mode"
echo right
