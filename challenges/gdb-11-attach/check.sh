#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(cat /root/done.txt 2>/dev/null)" = finished ] || fail "waiter has not finished"
echo right
