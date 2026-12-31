#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s jobs.py ] || fail "there is no jobs.py yet"
shows() {
  got=$(gdb -q -nx -batch -ex 'source jobs.py' -ex "jobs $1" ./queue 2>&1 | tr '\n' ' ')
  [ "$got" = "$2" ] || fail "jobs $1 prints: $got"
}
shows waiting '28 3 19 7 40 '
shows 'waiting->next->next' '19 7 40 '
shows '&r1' '51 66 '
shows failed ''
echo right
