#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(machinectl show web -p Leader --value 2>/dev/null)
[ -n "$want" ] || fail "web is not running"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold web's leader PID"
echo right
