#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ "$(git branch --show-current)" = main ] || fail "you are on $(git branch --show-current)"
[ "$(subj)" = "Fix the tax rate" ] || fail "the last commit on main is: $(subj)"
[ -e cart.py ] && fail "main got more than that commit"
echo right
