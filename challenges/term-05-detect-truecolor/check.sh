#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
t() { [ "$(env COLORTERM="$1" TERM="$2" bash colors.sh 2>/dev/null)" = "$3" ] || fail "with COLORTERM='$1' and TERM=$2, colors.sh should print $3"; }
t truecolor xterm-256color truecolor
t 24bit linux truecolor
t '' xterm-256color 256
t '' foot 256
t '' linux basic
t '' vt100 basic
echo right
