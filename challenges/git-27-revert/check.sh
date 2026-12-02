#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
git log --format=%s | grep -q "^Revert \"Point the database at staging\"" || fail "there is no revert commit"
grep -q "host = localhost" config.ini || fail "config.ini does not point at localhost again"
[ "$(git rev-list --count HEAD)" = 5 ] || fail "keep the history: there should be 5 commits"
echo right
