#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -L copy.txt ] && fail "copy.txt is a symbolic link"
[ -e copy.txt ] || fail "copy.txt does not exist yet"
[ "$(stat -c %i copy.txt)" = "$(stat -c %i data.txt)" ] || fail "copy.txt is a separate file"
echo right
