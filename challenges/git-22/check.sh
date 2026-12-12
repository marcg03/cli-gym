#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ -z "$(git diff --name-only -- config.ini)" ] || fail "config.ini still has changes"
[ -n "$(git diff --name-only -- app.py)" ] || fail "the changes to app.py are gone too"
echo right
