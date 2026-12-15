#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
cmp -s /tmp/.gym/guard /tmp/.gym/guard.orig || fail "the file /tmp/.gym/guard changed"
[ "$(cat /root/done.txt 2>/dev/null)" = unlocked ] || fail "guard has not unlocked"
echo right
