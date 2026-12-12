#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(tmux list-panes -t grid -F '#{pane_top}' | sort -u | wc -l)" = 2 ] && [ "$(tmux list-panes -t grid -F '#{pane_left}' | sort -u | wc -l)" = 2 ] || fail "the panes are not a 2 by 2 grid"
echo right
