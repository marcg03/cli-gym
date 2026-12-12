#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f out.txt ] || fail "no out.txt"
[ "$(cat out.txt)" = bob ] || fail "out.txt does not hold the user who failed to su to root"
echo right
