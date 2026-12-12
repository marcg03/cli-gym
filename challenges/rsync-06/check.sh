#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q 'deleting *old.html' out.txt || fail "the deletion of old.html is not listed"
grep -q 'f.* about.html' out.txt || fail "the new about.html is not listed"
[ -e backup/old.html ] && [ ! -e backup/about.html ] || fail "backup was changed: use a dry run"
echo right
