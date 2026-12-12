#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ "$(subj)" = "Add a TODO for retries" ] || fail "the last commit is: $(subj)"
[ "$(git log -1 --format=%an HEAD~1)" = "Bo Chen" ] || fail "the authors were not kept"
echo right
