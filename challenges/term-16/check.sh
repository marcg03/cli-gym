#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$TERM" = xterm-kitty ] || fail "TERM is $TERM: keep xterm-kitty and install its entry instead"
tput -T xterm-kitty colors > /dev/null 2>&1 || fail "xterm-kitty is still unknown here"
infocmp -x xterm-kitty 2>/dev/null | grep -qw Tc || fail "the entry lost its Tc (24-bit color) flag: compile with -x"
echo right
