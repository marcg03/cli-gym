#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
diff -r data copy >/dev/null || fail "copy still differs: $(diff -rq data copy | head -n 1)"
echo right
