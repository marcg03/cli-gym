#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
got=$(tr -d ' \n' < out.txt)
want=$(gym-toolchain gdb -q -batch -ex 'p/x $pc' ./walk core 2>/dev/null | sed -n 's/^[$]1 = //p')
[ "$((got))" = "$((want))" ] 2>/dev/null || fail "out.txt holds: $got"
echo right
