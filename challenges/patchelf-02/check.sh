#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(./tool 2>&1)" = "tool ok" ] || fail "./tool says: $(./tool 2>&1)"
echo right
