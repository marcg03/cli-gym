#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
links() { ls -d system-*-link 2>/dev/null | sed 's/system-\(.*\)-link/\1/' | sort -n | tr '\n' ' '; }
grep -q -- '2w' clean.sh && fail "clean.sh still says 2w"
[ "$(links)" = "3 4 " ] || fail "these generations are left: $(links)"
echo right
