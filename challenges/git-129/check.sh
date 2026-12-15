#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
git diff --name-only | grep -qx new.py || fail "git diff doesn't show new.py"
git diff --cached --name-only | grep -qx new.py && fail "new.py's content is staged; record it without content"
true
echo right
