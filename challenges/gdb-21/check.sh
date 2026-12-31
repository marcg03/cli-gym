#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s money.py ] || fail "there is no money.py yet"
shows() {
  got=$(gdb -q -nx -batch -ex 'source money.py' -ex "print $1" ./till 2>&1 | tail -n 1)
  [ "$got" = "\$1 = $2" ] || fail "print $1 shows: $got"
}
shows coffee '12.50 EUR'
shows gum '0.05 USD'
shows last '{id = 71, price = 2000.00 CHF}'
shows last.id 71
echo right
