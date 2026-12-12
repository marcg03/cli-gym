#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(bash report.sh)" = ERROR ] || fail "piped or saved, report.sh should print plain ERROR"
python3 -I "$CHALLENGE/on-pty.py" /tmp/.out -- bash report.sh > /dev/null
grep -q $'\e\\[31m' /tmp/.out || fail "on a terminal, report.sh should print ERROR in red"
echo right
