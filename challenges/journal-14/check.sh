#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(journalctl -b 5172d303e3ad61b490342911f993ebfd -k -o cat)
[ -n "$want" ] || fail "the journal has no earlier boots: gym restart"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold that boot's kernel messages"
echo right
