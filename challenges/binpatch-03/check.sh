#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f /tmp/.gym/batch.orig ] || fail "the original copy is missing; run gym restart"
n=$(cmp -l /tmp/.gym/batch.orig batch | wc -l)
[ "$n" = 1 ] || fail "batch differs from the original in $n bytes, not 1"

out=$(./batch 50 2>&1) || fail "./batch 50 fails: $out"
./batch 150 >/dev/null 2>&1 && fail "./batch 150 succeeds: the limit should be 100"
echo right
