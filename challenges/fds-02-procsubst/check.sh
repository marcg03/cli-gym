#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

typed() { grep -qE "$1" .bash_history 2>/dev/null; }
typed '<\(' || fail "use process substitution: <(...)"
[ "$(cat out.txt 2>/dev/null)" = "$(diff <(sort a.txt) <(sort b.txt))" ] || fail "out.txt is not the diff of the sorted files"
echo right
