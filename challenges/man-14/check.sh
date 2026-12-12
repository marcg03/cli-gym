#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
MANPATH=$HOME/man: apropos greet 2>/dev/null | grep -q '^greet (1)' || fail "apropos still doesn't find greet"
echo right
