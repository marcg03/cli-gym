#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
read -r name off < out.txt
[ "$name" = libc.so.6 ] || fail "the module is not $name"
want=$(gym-toolchain gdb -q -batch -ex 'info proc mappings' -ex 'p/x $pc' ./tally core 2>/dev/null | awk '$5 ~ /libc.so.6$/ && !b {b = $1} /^\$1 = / {pc = $3} END {printf "%d", strtonum(pc) - strtonum(b)}')
[ "$((off))" = "$want" ] 2>/dev/null || fail "the offset is not $off"
echo right
