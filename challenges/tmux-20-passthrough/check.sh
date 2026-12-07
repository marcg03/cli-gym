#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(tmux show -gv allow-passthrough)" = on ] || fail "allow-passthrough is $(tmux show -gv allow-passthrough)"
echo right
