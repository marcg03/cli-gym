#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ "$(git branch --show-current)" = main ] || fail "you are on $(git branch --show-current), not main"
[ "$(subj)" = "Add the cart" ] || fail "main's last commit is: $(subj)"
[ "$(git log -1 --format=%p HEAD | wc -w)" = 1 ] || fail "the last commit is a merge commit"
git merge-base --is-ancestor feature HEAD && fail "feature's commits are in main's history"
[ "$(git show HEAD:cart.py 2>/dev/null)" = "$(git show feature:cart.py)" ] || fail "main doesn't have feature's cart.py"
[ -z "$(git status --porcelain --untracked-files=no)" ] || fail "there are uncommitted changes left"
echo right
