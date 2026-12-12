#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -x app ] || fail "app does not exist yet"
[ "$(./app 2>&1)" = "level 3, limit 750" ] || fail "./app prints: $(./app 2>&1)"
echo right
