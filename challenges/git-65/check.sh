#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ "$(git rev-list --count HEAD)" = 5 ] || fail "there are $(git rev-list --count HEAD) commits, expected 5"
[ "$(subj)" = "Wire up production" ] || fail "the last commit is: $(subj)"
[ "$(subj HEAD~1)" = "Write the install notes" ] || fail "older commits changed"
grep -q TODO app.py && grep -q prod.db config.ini || fail "the changes are lost"
echo right
