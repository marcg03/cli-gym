#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -z "$(python3 -c "import tool" 2>&1)" ] || fail "importing tool still prints something"
[ "$(python3 tool.py)" = cleaning ] || fail "running tool.py should still clean"
echo right
