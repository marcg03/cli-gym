#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
r=$(git branch -r | grep -v -- '->' | tr -d ' ' | tr '\n' ' ')
[ "$r" = "origin/hotfix origin/main " ] || fail "git branch -r lists: $r"
echo right
