#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(cat /tmp/tally.calls 2>/dev/null)" = 4 ] || fail "tally.sh ran with: $(tr '\n' ' ' < /tmp/tally.calls 2>/dev/null) arguments"
echo right
