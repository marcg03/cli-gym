#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ "$(git rev-list --count HEAD)" = 2 ] || fail "there should be one new commit"
[ "$(git log -1 --format=%s)" = "update notes" ] || fail "the new commit's message should be: update notes"
[ -z "$(git status --porcelain)" ] || fail "nothing should be left uncommitted"
echo right
