#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ "$(git branch --show-current)" = report-export ] || fail "you are on $(git branch --show-current)"
echo right
