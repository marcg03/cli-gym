#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
grep -q tput warn.sh || fail "warn.sh should use tput"
[ "$(bash warn.sh)" = "$(tput bold)Warning:$(tput sgr0) disk almost full" ] || fail "warn.sh does not print Warning: in bold, then the rest in normal text"
echo right
