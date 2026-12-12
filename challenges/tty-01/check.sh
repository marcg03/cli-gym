#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

t=$(ps -o tty= -p $$ | tr -d ' ')
[ "$(cat out.txt 2>/dev/null)" = "/dev/$t" ] || fail "out.txt does not hold your terminal"
echo right
