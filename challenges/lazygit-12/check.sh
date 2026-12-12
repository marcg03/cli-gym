#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ "$(git rev-list --count HEAD)" = 2 ] || fail "there should be two commits left"
[ "$(git show HEAD:f.txt | wc -l)" = 2 ] || fail "the last commit should hold both lines of f.txt"
git log -1 --format=%B | grep -q "add f" || fail "the last commit should keep the message add f"
echo right
