#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
tmux show -s terminal-features | grep -qE '(foot|\*)[^:]*:.*RGB' || fail "terminal-features has no RGB entry matching foot"
echo right
