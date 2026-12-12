#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
run() { python3 -I "$CHALLENGE/on-pty.py" /tmp/.out "$@" -- bash confirm.sh; }
rm -f answer.txt
r=$(run y)
[ "$(cat answer.txt 2>/dev/null)" = yes ] || fail "pressing y alone (no Enter) did not save yes"
case $r in *icanon=1*) ;; *) fail "the terminal is left without canonical mode" ;; esac
rm -f answer.txt
run n > /dev/null
[ "$(cat answer.txt 2>/dev/null)" = no ] || fail "pressing n alone did not save no"
rm -f answer.txt
echo right
