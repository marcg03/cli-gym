#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
git diff --quiet -- config.ini || fail "config.ini still has changes"
git diff --quiet -- app.py && fail "app.py's changes are gone from your files"
[ "$(git stash list | wc -l)" = 1 ] || fail "there should be exactly one stash"
[ "$(git stash show --name-only stash@{0})" = config.ini ] || fail "the stash should hold config.ini only, it holds: $(git stash show --name-only stash@{0} | tr '\n' ' ')"
echo right
