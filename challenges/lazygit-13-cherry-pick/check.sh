#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
cd project || exit 1
fail() { echo "failed: $1"; exit 1; }
[ "$(git branch --show-current)" = main ] || fail "you should still be on main"
[ "$(git log --format=%s | paste -sd,)" = "add h,first version" ] || fail "main should have add h on top of first version, and not add f"
echo right
