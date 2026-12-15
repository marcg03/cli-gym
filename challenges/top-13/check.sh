#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
n=$(grep -c . out.txt)
[ "$n" = 6 ] || fail "out.txt has $n lines, not 6"
grep -qvE '^[0-9]+(\.[0-9]+)?$' out.txt && fail "every line should be a number, as: $(grep -vE '^[0-9.]+$' out.txt | head -1)"
busy=$(awk '$1 > 0' out.txt | wc -l)
[ "$busy" -ge 3 ] || fail "only $busy samples above 0: are these the cruncher's?"
echo right
