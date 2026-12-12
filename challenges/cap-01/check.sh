#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = cap_net_bind_service ] || fail "out.txt does not name worker's capability"
echo right
