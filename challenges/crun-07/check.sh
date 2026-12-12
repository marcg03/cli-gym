#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(crun state demo 2>/dev/null | jq .pid)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold demo's PID"
echo right
