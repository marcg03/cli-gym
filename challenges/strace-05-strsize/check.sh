#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = "k7Qp-2xLm-9fRt-WvZ3-hN8c-Yb4e-Ts6u-Pq1j-Dm5g" ] || fail "out.txt holds: $(cat out.txt)"
echo right
