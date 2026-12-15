#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
grep -q '^calibrated [0-9]*$' /root/done.txt 2>/dev/null || fail "meter has not finished"
echo right
