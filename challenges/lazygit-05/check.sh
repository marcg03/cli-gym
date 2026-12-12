#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ "$(git rev-list --count HEAD)" = 2 ] || fail "there should still be two commits"
[ "$(git log -1 --format=%s)" = "add notes" ] || fail "the last commit should keep its message: add notes"
[ "$(git show HEAD:notes.txt | wc -l)" = 2 ] || fail "the last commit should hold both lines of notes.txt"
[ -z "$(git status --porcelain)" ] || fail "nothing should be left uncommitted"
echo right
