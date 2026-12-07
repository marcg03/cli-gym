#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f ~/.terminfo/f/foot-direct ] || fail "~/.terminfo/f/foot-direct does not exist"
TERMINFO=~/.terminfo infocmp -x foot-direct 2>/dev/null | grep -qw RGB || fail "the compiled entry has no RGB"
echo right
