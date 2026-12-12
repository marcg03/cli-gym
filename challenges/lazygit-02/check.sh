#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ "$(git rev-list --count HEAD)" = 2 ] || fail "there should be exactly one new commit"
[ "$(git log -1 --format=%s)" = "update notes" ] || fail "the new commit's message should be: update notes"
[ "$(git show --name-only --format= HEAD)" = notes.txt ] || fail "the new commit should hold notes.txt and nothing else"
[ "$(git status --porcelain)" = " M app.conf" ] || fail "app.conf should still be changed and not staged"
echo right
