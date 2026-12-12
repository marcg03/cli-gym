#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(readlink /proc/1/ns/net)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold PID 1's network namespace"
echo right
