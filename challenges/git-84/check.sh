#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ -x .git/hooks/pre-commit ] || fail ".git/hooks/pre-commit is missing or not executable"
rm -rf /tmp/hk && cp -r . /tmp/hk && cd /tmp/hk
echo "x = 1  # DEBUG" >> app.py && git add app.py
git commit -qm probe >/dev/null 2>&1 && fail "a commit with DEBUG went through"
git checkout -q HEAD -- app.py && echo "x = 1" >> app.py && git add app.py
git commit -qm probe >/dev/null 2>&1 || fail "a clean commit was blocked"
echo right
