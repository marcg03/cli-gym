#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ -d shop/.git ] || fail "shop is not a clone yet"
cd shop
[ "$(git branch --show-current)" = release ] || fail "shop has $(git branch --show-current) checked out"
[ "$(git branch -r | tr -d ' ' | tr '\n' ' ')" = "origin/release " ] || fail "shop has these remote branches: $(git branch -r | tr '\n' ' ')"
echo right
