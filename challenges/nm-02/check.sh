#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(sort out.txt 2>/dev/null | tr "\n" " ")" = "$(nm -u lib.o | awk "{print \$2}" | sort | tr "\n" " ")" ] || fail "out.txt holds: $(cat out.txt 2>/dev/null | tr "\n" " ")"
[ -s out.txt ] || fail "out.txt is empty"
echo right
