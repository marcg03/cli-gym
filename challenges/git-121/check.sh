#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ "$(git log -1 --format=%p HEAD | wc -w)" = 1 ] || fail "the last commit should be a new, plain commit"
[ "$(git log -1 --format=%s HEAD~1)" = "Merge the cart" ] || fail "the merge commit should stay in history, just below your new commit"
[ "$(git rev-parse HEAD^{tree})" = "$(git rev-parse HEAD~1^1^{tree})" ] || fail "the files don't match main before the merge yet"
echo right
