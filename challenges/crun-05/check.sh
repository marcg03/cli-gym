#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(crun exec demo hostname 2>/dev/null)
[ -n "$want" ] || fail "demo is not running"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold demo's hostname"
echo right
