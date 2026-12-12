#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
h=$(cat out.txt 2>/dev/null)
[ "$(git log -1 --format=%s "$h" 2>/dev/null)" = "On main: half-done billing" ] || fail "out.txt does not hold the stash commit"
echo right
