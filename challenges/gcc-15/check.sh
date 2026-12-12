#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -x app ] || fail "app does not exist yet"
t=$(mktemp -d); cp -r . "$t/moved" 2>/dev/null
[ "$(env -u LD_LIBRARY_PATH "$t/moved/app" 2>&1)" = "area 42" ] || fail "the moved app prints: $(env -u LD_LIBRARY_PATH "$t/moved/app" 2>&1)"
echo right
