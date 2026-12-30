#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

got=$(cat out.txt 2>/dev/null)
[ "${got%.slice}" = batch ] || fail "out.txt does not hold the right slice"
echo right
