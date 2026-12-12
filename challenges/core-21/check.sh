#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = "photo-resize.service" ] || fail "out.txt holds: $(cat out.txt)"
echo right
