#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(printf 'bolt-364\nbracket-328\nhinge-325\nwasher-179\nhinge-116\nhinge-66\nclamp-45\nclamp-25\nbracket-24')
[ "$(cat out.txt)" = "$want" ] || fail "out.txt is not the list of items with qty 0; it starts with: $(head -n 3 out.txt | tr '\n' ' ')"
echo right
