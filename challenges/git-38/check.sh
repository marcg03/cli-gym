#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ "$(git branch --show-current)" = feature ] || fail "you are on $(git branch --show-current)"
git merge-base --is-ancestor main feature || fail "feature does not sit on top of main"
[ "$(git rev-list --count --merges main..feature)" = 0 ] || fail "there is a merge commit"
[ "$(git rev-list --count main..feature)" = 2 ] || fail "feature should have its 2 commits on top"
echo right
