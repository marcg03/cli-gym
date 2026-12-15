#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f /tmp/.gym/gate.orig ] || fail "the original copy is missing; run gym restart"
n=$(cmp -l /tmp/.gym/gate.orig gate | wc -l)
[ "$n" = 1 ] || fail "gate differs from the original in $n bytes, not 1"

[ "$(./gate 2>&1)" = granted ] || fail "./gate prints: $(./gate 2>&1)"
echo right
