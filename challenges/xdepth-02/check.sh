#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -d shallow/.git ] || fail "shallow/ is not a git repository"
n=$(git -C shallow rev-list --count HEAD 2>/dev/null) || fail "shallow/ has no commits"
[ "$n" = 1 ] || fail "shallow/ has $n commits in its history, not 1"
[ "$(git -C shallow log -1 --format=%s)" = c4 ] || fail "the commit is not the latest one"
echo right
