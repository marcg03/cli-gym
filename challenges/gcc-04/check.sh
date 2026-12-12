#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -x calc ] || fail "calc does not exist yet"
[ "$(./calc 2>&1)" = "43" ] || fail "./calc prints: $(./calc 2>&1)"
echo right
