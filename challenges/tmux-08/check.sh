#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(tmux display -p -t proj '#{pane_current_path}' 2>/dev/null)" = /tmp/proj ] || fail "proj does not start in /tmp/proj"
echo right
