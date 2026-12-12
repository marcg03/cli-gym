#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -qiE '^(SIG)?USR2$' out.txt 2>/dev/null || fail "out.txt does not name the ignored signal"
echo right
