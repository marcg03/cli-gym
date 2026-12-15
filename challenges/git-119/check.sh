#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ -e .git/MERGE_HEAD ] && fail "the merge is still in progress"
[ "$(git rev-parse HEAD)" = "$(cat /tmp/before-merge)" ] || fail "main moved: it should be where it was before the merge"
[ -z "$(git status --porcelain --untracked-files=no)" ] || fail "files still differ from before the merge"
echo right
