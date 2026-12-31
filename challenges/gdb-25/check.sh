#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
run() { gdb -q -nx -batch -x change.py "$1" 2>&1 | tail -n 1; }
got=$(run ./bank)
[ "$got" = "before 100 after 350" ] || fail "change.py ends with: $got"
# The same script on a bank with other numbers.
other=$(mktemp -d)
trap 'rm -rf "$other"' EXIT
sed 's/balance = 100/balance = 7/; s/250/30/' "$CHALLENGE/start/bank.c" > "$other/bank.c"
gcc -g -O0 -o "$other/bank" "$other/bank.c"
got=$(run "$other/bank")
[ "$got" = "before 7 after 37" ] || fail "with a balance of 7 and a deposit of 30, change.py ends with: $got"
echo right
