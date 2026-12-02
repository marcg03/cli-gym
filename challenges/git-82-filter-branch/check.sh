#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ -n "$(git log --format=%h main -- secrets.env)" ] && fail "secrets.env is still in the history of main"
[ "$(git rev-list --count main)" = 5 ] || fail "commits were lost"
echo right
