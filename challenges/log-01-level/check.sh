#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f out.txt ] || fail "out.txt does not exist yet"
grep -q 'I/O error, sector 81920' out.txt || fail "out.txt misses the gym I/O error"
grep -q 'gym: eth1 link' out.txt && fail "out.txt also has messages less severe than err"
true
echo right
