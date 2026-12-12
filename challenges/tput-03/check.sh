#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
grep -q tput greet.sh || fail "greet.sh should use tput"
[ "$(bash greet.sh)" = "$(tput setaf 2)ok$(tput sgr0)" ] || fail "greet.sh does not print ok in green, then reset"
echo right
