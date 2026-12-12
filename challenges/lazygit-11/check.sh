#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ "$(git branch --show-current)" = main ] || fail "you should still be on main"
[ "$(git log -1 --format=%p | wc -w)" = 2 ] || fail "the last commit on main should be a merge commit"
[ -f f.txt ] || fail "f.txt from feature should be on main"
echo right
