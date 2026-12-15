#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
ran() { grep -qE "^ *(sudo )?btop( .*)?$1" .bash_history 2>/dev/null; }
ran '( -[A-Za-z]*t\b| --tty\b)' || fail "btop was not started in tty mode"
echo right
