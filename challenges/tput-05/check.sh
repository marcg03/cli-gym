#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(bash mark.sh)" = "$(tput clear)$(tput cup 5 10)X" ] || fail "mark.sh should print clear, then the move to row 5 column 10, then X"
echo right
