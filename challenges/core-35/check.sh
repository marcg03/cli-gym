#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(gdb -q -batch -ex 'x/i $pc' ./scan core 2>/dev/null | grep '^=>' | grep -o '(%[a-z0-9]*' | head -1 | tr -d '(%')
[ "$(cat out.txt)" = "$want" ] || fail "out.txt holds: $(head -c 300 out.txt)"
echo right
