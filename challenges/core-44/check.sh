#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(gym-toolchain gdb -q -batch -ex 'info symbol $pc' ./tally core 2>/dev/null | tail -1 | sed 's/.* of //')
[ "$(cat out.txt)" = "$want" ] || fail "out.txt holds: $(head -c 300 out.txt)"
echo right
