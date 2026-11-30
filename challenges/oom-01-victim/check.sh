#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(dmesg | sed -n 's/.*Killed process \([0-9]*\).*/\1/p' | tail -1)
[ -n "$want" ] || fail "the OOM killer hasn't run yet: wait a few seconds"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the PID the OOM killer killed"
echo right
