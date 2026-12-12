#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ "$(git rev-list --count HEAD)" = 2 ] || fail "there should be one new commit"
[ "$(git log -1 --format=%s)" = "spell two" ] || fail "the new commit's message should be: spell two"
[ "$(git show HEAD:numbers.txt | sed -n 2p)" = two ] || fail "the commit should change 2 to two"
[ "$(git show HEAD:numbers.txt | sed -n 28p)" = 28 ] || fail "the commit should leave 28 as it was"
[ "$(sed -n 28p numbers.txt)" = twenty-eight ] || fail "twenty-eight should still be in the file, uncommitted"
echo right
