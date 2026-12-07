#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
out() { bash "$1" < /dev/null > /tmp/.out 2>/dev/null; grep -zqP "$2" /tmp/.out; }
out note.sh '\x1b\[5 q' || fail "note.sh should switch to a blinking bar (5)"
out note.sh '\x1b\[5 q.*\x1b\[0? q' || fail "note.sh should switch back to the default cursor (0) after"
rm -f notes.txt
echo right
