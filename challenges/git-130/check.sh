#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ "$(subj)" = "Fix the typo" ] || fail "the last commit is: $(subj)"
[ "$(git log -1 --format='%an <%ae>')" = "Ana Ruiz <ana@example.com>" ] || fail "the author is $(git log -1 --format='%an <%ae>')"
[ "$(git log -1 --format='%cn')" = "Sam Lee" ] || fail "the committer should still be you (Sam Lee)"
echo right
