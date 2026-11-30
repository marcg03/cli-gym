#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -x score ] || fail "score does not exist yet"
[ "$(./score 2>&1)" = "score 27" ] || fail "./score prints: $(./score 2>&1)"
typed "gcc .*-O2" || fail "build it with -O2"
echo right
