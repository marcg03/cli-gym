#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = GYM_REGION_42 ] || fail "out.txt does not hold the variable report reads"
echo right
