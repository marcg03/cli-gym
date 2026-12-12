#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
git log --format=%s | grep -q "at staging" && fail "the commit is still there"
[ "$(git rev-list --count HEAD)" = 5 ] || fail "there should be 5 commits"
grep -q "host = localhost" config.ini || fail "config.ini still has its change"
echo right
