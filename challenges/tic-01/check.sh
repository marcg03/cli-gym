#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f ~/.terminfo/f/foot ] || fail "~/.terminfo/f/foot does not exist"
TERMINFO=~/.terminfo infocmp foot > /dev/null 2>&1 || fail "the entry in ~/.terminfo does not load"
echo right
