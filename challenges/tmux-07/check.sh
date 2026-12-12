#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(tmux show -gv prefix)" = C-a ] || fail "the prefix is $(tmux show -gv prefix)"
[ "$(tmux show -gv base-index)" = 1 ] || fail "windows start at $(tmux show -gv base-index)"
echo right
