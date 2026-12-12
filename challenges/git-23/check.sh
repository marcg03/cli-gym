#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ -z "$(git diff --cached --name-only -- config.ini)" ] || fail "config.ini is still staged"
[ -n "$(git diff --name-only -- config.ini)" ] || fail "the changes to config.ini are lost"
[ -n "$(git diff --cached --name-only -- app.py)" ] || fail "app.py should stay staged"
echo right
