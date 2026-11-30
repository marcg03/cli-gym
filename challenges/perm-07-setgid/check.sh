#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
mode() { stat -c %a "$1" 2>/dev/null; }

[ "$(mode team)" = 2755 ] || fail "team has mode $(stat -c %A team), not drwxr-sr-x"
echo right
