#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f out.txt ] || fail "out.txt does not exist yet"
grep -q 'I/O error, sector 81920' out.txt || fail "out.txt is not the kernel log"
grep -qE '^\[[A-Z][a-z]{2} [A-Z][a-z]{2} +[0-9]+ [0-9:]{8} [0-9]{4}\]' out.txt || fail "the times in out.txt are not dates"
echo right
