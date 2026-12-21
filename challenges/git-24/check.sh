#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
want='Add a TODO for retries'
[ "$(subj)" = "$want" ] || fail "the last commit's message doesn't match yet
  want: $want
  got:  $(subj)"
[ "$(git rev-list --count HEAD)" = 7 ] || fail "there should still be 7 commits"
echo right
