#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -e live/cache ] && fail "live/cache is still there"
for f in index.html about.html img/logo.png; do cmp -s "site/$f" "live/$f" || fail "live/$f is missing or differs"; done
[ -e site/cache/x ] || fail "site/cache is gone: only the mirror should lose it"
echo right
