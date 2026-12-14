#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# =work matches the exact name; plain -t work also matches a prefix such as work-0.
if ! tmux has-session -t '=work' 2>/dev/null; then
    names=$(tmux list-sessions -F '#{session_name}' 2>/dev/null | paste -sd ' ')
    fail "no session named exactly work${names:+ (sessions: $names)}"
fi
echo right
