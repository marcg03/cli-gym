#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(tmux show -wv -t fleet synchronize-panes 2>/dev/null)" = on ] || fail "synchronize-panes is not on"
echo right
