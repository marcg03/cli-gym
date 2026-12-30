#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f out.txt ] || fail "out.txt does not exist yet"
[ "$(cat out.txt)" = scan ] || fail "out.txt does not name the broken package"
echo right
