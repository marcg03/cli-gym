#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ -e build ] && fail "build/ is still there"
[ -e main.o ] && fail "main.o is still there"
[ -f notes.txt ] || fail "notes.txt is gone: it wasn't build output"
[ -f ideas/one.txt ] || fail "ideas/one.txt is gone: it wasn't build output"
[ -f .gitignore ] || fail ".gitignore is gone"
echo right
