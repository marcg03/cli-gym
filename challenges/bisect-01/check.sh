#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

runs=$(cat "$HOME/.gym-tests" 2>/dev/null | wc -l)
[ "$(sed -n 1p out.txt 2>/dev/null)" = 41 ] || fail "line 1 is not the first failing generation"
[ "$(sed -n 2p out.txt)" = "max_body=4m" ] || fail "line 2 is not the line that generation changed"
[ "$runs" -le 8 ] || fail "you ran $runs tests; bisecting 64 generations takes 6 or 7"
echo "right ($runs tests)"
