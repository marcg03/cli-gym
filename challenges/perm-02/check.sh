#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
mode() { stat -c %a "$1" 2>/dev/null; }

[ "$(mode secret.txt)" = 600 ] || fail "secret.txt has mode $(stat -c %A secret.txt), not rw-------"
echo right
