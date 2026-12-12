#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
t=$(tmux show -sv escape-time 2>/dev/null) || fail "the tmux server is not running: gym restart"
[ "$t" -le 50 ] || fail "escape-time is $t ms"
echo right
