#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = batch-7731.tmp ] || fail "out.txt does not hold the name of the file"
echo right
