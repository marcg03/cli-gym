#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(gdb -q -batch -ex 'p ((long)$_siginfo._sifields._sigfault.si_addr - ((long)$rcx - 4 * (long)$rsi)) / 4' ./sums core 2>/dev/null | sed -n 's/^[$]1 = //p')
[ "$(cat out.txt)" = "$want" ] || fail "out.txt holds: $(head -c 300 out.txt)"
echo right
