#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -x root ] || fail "root does not exist yet"
[ "$(./root 2>&1)" = "42" ] || fail "./root prints: $(./root 2>&1)"
echo right
