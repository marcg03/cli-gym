#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(gym-toolchain gdb -q -batch -p "$(pgrep -x meter)" -ex 'p (long)calibration' 2>/dev/null | sed -n 's/^[$]1 = //p')
[ "$(cat out.txt)" = "$want" ] || fail "out.txt holds: $(cat out.txt)"
echo right
