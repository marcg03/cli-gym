#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
rm -f *.o *.d app; make -s >/dev/null 2>&1 || fail "make fails"
[ -x app ] || fail "app does not exist yet"
[ "$(./app 2>&1)" = "area 42" ] || fail "./app prints: $(./app 2>&1)"
touch -d '+2 seconds' geo.h
make -q app 2>/dev/null && fail "app is still up to date after geo.h changed"
echo right
