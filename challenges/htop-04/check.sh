#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
ran() { grep -qE "^ *(sudo )?htop( .*)?$1" .bash_history 2>/dev/null; }
ran '( -F ?| --filter[= ])[^ ]' || fail "htop was not started with a filter"
echo right
