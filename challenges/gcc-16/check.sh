#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -q -- '-lgeo' build.sh || fail "keep linking with -lgeo"
rm -f app; sh build.sh >/dev/null 2>&1 || fail "build.sh still fails"
[ -x app ] || fail "app does not exist yet"
[ "$(./app 2>&1)" = "area 42" ] || fail "./app prints: $(./app 2>&1)"
echo right
