#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ -z "$(git status --porcelain)" ] || fail "the working tree should be clean"
git stash list | grep -q "wip$" || fail "there should be a stash named wip"
echo right
