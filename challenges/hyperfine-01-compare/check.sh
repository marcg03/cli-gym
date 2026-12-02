#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -q '| Command' out.md 2>/dev/null || fail "out.md is not a hyperfine markdown table"
grep -q 'grep.sh' out.md && grep -q 'awk.sh' out.md || fail "out.md needs both commands"
echo right
