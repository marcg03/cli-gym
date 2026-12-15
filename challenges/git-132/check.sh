#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ "$(git branch --show-current)" = release ] || fail "you are on $(git branch --show-current)"
[ "$(git rev-parse --abbrev-ref release@{upstream} 2>/dev/null)" = origin/release ] || fail "release does not track origin/release"
[ "$(git rev-parse release)" = "$(git rev-parse origin/release)" ] || fail "release doesn't start at origin/release"
echo right
