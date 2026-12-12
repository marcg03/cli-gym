#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f out.txt ] || fail "no out.txt"
[ "$(cat out.txt)" = "$(printf 'dave\nerin')" ] || fail "out.txt does not list exactly the users the account step refuses"
echo right
