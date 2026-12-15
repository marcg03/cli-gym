#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -x calc ] || fail "no calc"
readelf -lW calc | grep -q INTERP && fail "calc still asks for a loader"
readelf -d calc 2>/dev/null | grep -q NEEDED && fail "calc still needs shared libraries"
[ "$(./calc 6 7)" = 42 ] || fail "calc prints: $(./calc 6 7 2>&1)"
echo right
