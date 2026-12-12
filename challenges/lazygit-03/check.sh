#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ "$(git rev-list --count HEAD)" = 2 ] || fail "there should be one new commit"
[ "$(git log -1 --format=%s)" = "update all" ] || fail "the new commit's message should be: update all"
[ -z "$(git status --porcelain)" ] || fail "every change should be in the commit"
echo right
