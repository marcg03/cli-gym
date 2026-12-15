#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
ran() { grep -qE "^ *(sudo )?htop( .*)?$1" .bash_history 2>/dev/null; }
ran '( -s ?| --sort-key[= ])(PERCENT_MEM|M_RESIDENT)\b' || fail "htop was not started sorted by memory"
echo right
