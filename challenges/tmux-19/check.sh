#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(tmux show -sv set-clipboard)" = on ] || fail "set-clipboard is $(tmux show -sv set-clipboard)"
echo right
