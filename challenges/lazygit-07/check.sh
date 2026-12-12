#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ "$(git branch --show-current)" = feature ] || fail "the current branch should be feature"
echo right
