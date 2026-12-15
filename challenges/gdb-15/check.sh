#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
grep -q '^files=[0-9]* bytes=[0-9]*$' /root/state.txt 2>/dev/null || fail "no state in /root/state.txt"
pgrep -x archivist >/dev/null || fail "archivist is not running any more"
echo right
