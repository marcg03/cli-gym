#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = "$(printf 'q1.txt\nq2.txt\nsummary.md')" ] || { echo "failed: out.txt should list the files in my reports. It holds:"; cat out.txt; exit 1; }
echo right
