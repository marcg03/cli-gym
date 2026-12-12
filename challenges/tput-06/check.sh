#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(bash view.sh)" = "$(tput smcup)$(cat notes.txt)"$'\n'"$(tput rmcup)" ] || fail "view.sh should print smcup, the notes, then rmcup"
echo right
