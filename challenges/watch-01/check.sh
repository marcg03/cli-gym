#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
typed '^watch .*-n *2' && typed '^watch .*-d' || fail "not done yet"
echo right
