#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f secret.txt ] || fail "secret.txt does not exist yet"
grep -qxE '[0-9a-f]{64}' secret.txt || fail "secret.txt should hold one line of 64 hex digits"
[ "$(wc -l < secret.txt)" = 1 ] || fail "secret.txt should hold one line"
echo right
