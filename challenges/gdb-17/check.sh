#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = word_count ] || fail "out.txt holds: $(head -n 3 out.txt)"
echo right
