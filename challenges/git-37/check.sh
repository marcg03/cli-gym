#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ -e .git/MERGE_HEAD ] && fail "the merge is not finished"
grep -q "replica.db" config.ini || fail "config.ini does not hold the feature version"
grep -q "<<<<<<<" config.ini && fail "conflict markers are left"
[ "$(git rev-list --count --merges HEAD)" = 1 ] || fail "there is no merge commit"
echo right
