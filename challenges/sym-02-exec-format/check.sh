#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -qiE '^(aarch64|arm64|arm aarch64)$' out.txt 2>/dev/null || fail "out.txt does not name the architecture of tool"
echo right
