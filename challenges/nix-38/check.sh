#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is missing or empty"
[ "$(cat out.txt)" = 0002-games.patch ] || fail "out.txt does not name the file that raises the limit to 4096"
echo right
