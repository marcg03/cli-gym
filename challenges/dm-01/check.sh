#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = "$(dmsetup table data)" ] || fail "out.txt does not hold the table of data"
echo right
