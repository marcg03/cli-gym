#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
for t in customers orders; do grep -qw "$t" out.txt 2>/dev/null || fail "out.txt does not list $t"; done
echo right
