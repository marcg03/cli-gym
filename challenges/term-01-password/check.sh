#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
run() { python3 -I "$CHALLENGE/on-pty.py" /tmp/.out "$@" -- bash ask.sh; }
rm -f pw.txt
r=$(run 'hunter2\r')
[ "$(cat pw.txt 2>/dev/null)" = hunter2 ] || fail "ask.sh did not save the typed password to pw.txt"
grep -q hunter2 /tmp/.out && fail "the password showed on the screen as it was typed"
case $r in *echo=1*) ;; *) fail "echo is still off after ask.sh ends" ;; esac
r=$(run 'hun\x03')
case $r in *echo=1*) ;; *) fail "echo stays off after Ctrl-C at the prompt" ;; esac
rm -f pw.txt
echo right
