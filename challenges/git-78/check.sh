#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
git bundle verify -q shop.bundle >/dev/null 2>&1 || fail "shop.bundle is not a valid bundle"
[ "$(git bundle list-heads shop.bundle | grep -c refs/heads/)" = 4 ] || fail "the bundle does not hold all 4 branches"
echo right
