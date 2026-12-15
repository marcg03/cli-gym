#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ "$(git remote get-url origin)" = /tmp/new-server.git ] || fail "origin points at $(git remote get-url origin)"
[ "$(git remote | tr '\n' ' ')" = "origin " ] || fail "the remotes are: $(git remote | tr '\n' ' ')"
git rev-parse -q --verify refs/remotes/origin/main > /dev/null || fail "origin/main is gone"
echo right
