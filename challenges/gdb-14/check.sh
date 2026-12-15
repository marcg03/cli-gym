#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(cat /root/done.txt 2>/dev/null)" = "door open" ] || fail "doorman has not opened the door"
echo right
