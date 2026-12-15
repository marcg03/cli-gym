#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ "$(git stash list | wc -l)" = 2 ] || fail "both stashes should still be in the list"
[ "$(cat tax.py 2>/dev/null)" = "RATE = 0.21" ] || fail "tax.py from the tax stash isn't in your files"
grep -q 'timeout=90' app.py && fail "you applied the other stash too"
true
echo right
