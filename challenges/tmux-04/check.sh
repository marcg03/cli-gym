#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
tmux list-windows -t dev -F '#W' 2>/dev/null | grep -qx logs || fail "dev has no window named logs"
[ "$(tmux list-panes -t dev:logs | wc -l)" = 2 ] || fail "logs needs two panes"
[ "$(tmux list-panes -t dev:logs -F '#{pane_top}' | sort -u | wc -l)" = 1 ] || fail "the panes are stacked, not side by side"
echo right
