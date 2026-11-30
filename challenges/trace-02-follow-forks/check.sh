#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = /etc/gym/worker-714.conf ] || fail "out.txt does not hold the file the child opens"
echo right
