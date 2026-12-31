#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s len.py ] || fail "there is no len.py yet"
got=$(gdb -q -nx -batch -ex 'source len.py' -ex 'break poll_once if $len(inbox) == 3' -ex run -ex 'print $len(inbox) * 10 + $len(inbox->next)' ./inbox 2>&1 | tail -n 1)
[ "$got" = '$1 = 32' ] || fail "with a list of 3, print \$len(inbox) * 10 + \$len(inbox->next) shows: $got"
[ "$(cat out.txt 2>/dev/null)" = 51 ] || fail "out.txt holds: $(head -n 3 out.txt 2>/dev/null)"
echo right
