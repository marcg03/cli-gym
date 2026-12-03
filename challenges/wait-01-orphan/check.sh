#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -s child.pid ] || fail "run ./spawn first"
want=$(ps -o ppid= -p "$(cat child.pid)" | tr -d ' ')
[ -n "$want" ] || fail "the child is gone: run ./spawn again"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the child's parent"
echo right
