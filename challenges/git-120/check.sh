#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ -e .git/MERGE_HEAD ] && fail "the merge is still in progress"
git merge-base --is-ancestor feature HEAD || fail "feature is not merged into main"
grep -q 'host = replica.db' config.ini || fail "config.ini should take feature's host"
grep -q 'size = 256' config.ini || fail "main's cache size (256) got lost"
grep -q '<<<<<<<' config.ini && fail "config.ini still has conflict markers"
[ -z "$(git status --porcelain --untracked-files=no)" ] || fail "there are uncommitted changes left"
echo right
