#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = /var/lib/hog ] || fail "out.txt does not hold hog's working folder"
echo right
