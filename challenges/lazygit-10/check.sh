#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ "$(git rev-list --count HEAD)" = 2 ] || fail "there should still be two commits"
[ "$(git log -1 --format=%s)" = "add b" ] || fail "the last commit's message should be: add b"
echo right
