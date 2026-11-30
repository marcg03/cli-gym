#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ "$(git rev-list --count HEAD)" = 1 ] || fail "there should be no new commit"
[ "$(cat app.conf)" = "timeout = 30" ] || fail "app.conf should be back to its committed version"
[ "$(git status --porcelain)" = " M notes.txt" ] || fail "notes.txt should keep its changes, unstaged"
echo right
