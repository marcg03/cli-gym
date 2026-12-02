#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ "$(git -C /tmp/hotfix branch --show-current 2>/dev/null)" = hotfix ] || fail "/tmp/hotfix is not a worktree on hotfix"
[ "$(git branch --show-current)" = main ] || fail "this folder left main"
echo right
