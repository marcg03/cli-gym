#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ "$(git rev-list --count HEAD)" = 7 ] || fail "there should still be 7 commits"
h=$(git log --format=%h --grep="login timeout")
git show --name-only --format= $h | grep -q "^LOGIN.md$" || fail "LOGIN.md is not in Add a login timeout"
git log --format=%s | grep -q "^fixup!" && fail "a fixup! commit is left"
echo right
