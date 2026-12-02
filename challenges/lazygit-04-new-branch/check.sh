#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ "$(git branch --show-current)" = fix-typo ] || fail "the current branch should be fix-typo"
[ "$(git rev-parse fix-typo)" = "$(git rev-parse main)" ] || fail "fix-typo should start where main is"
echo right
