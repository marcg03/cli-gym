#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f out.txt ] || fail "no out.txt"
[ "$(tr -d ' \n' < out.txt)" = 2 ] || fail "out.txt does not hold alice's number of failed logins"
echo right
