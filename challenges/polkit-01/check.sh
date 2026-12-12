#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(systemctl show -p MainPID --value polkit)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold polkit's PID"
echo right
