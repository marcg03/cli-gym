#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(sort out.txt 2>/dev/null)" = "$(printf 'cache.db\nold.log\n')" ] || fail "out.txt does not list the deleted files"
echo right
