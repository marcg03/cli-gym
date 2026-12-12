#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = "$(tmux list-windows -t ops -F '#{window_name} #{pane_current_command}')" ] || fail "out.txt holds: $(cat out.txt)"
echo right
