#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ "$(subj)" = "Mention the tests" ] || fail "your commit is not on top: $(subj)"
[ "$(subj HEAD~1)" = "Change the port" ] || fail "the new commit from origin is not under yours"
[ "$(git rev-list --count --merges HEAD)" = 0 ] || fail "there is a merge commit"
echo right
