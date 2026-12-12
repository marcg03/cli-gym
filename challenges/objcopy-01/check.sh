#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
readelf -S app.debug 2>/dev/null | grep -q '\.debug_info' || fail "app.debug has no debug info"
readelf -S app | grep -q '\.debug_info' && fail "app still has debug info"
readelf -S app | grep -q '\.gnu_debuglink' || fail "app has no debuglink"
[ "$(./app)" = 2 ] || fail "app no longer runs"
echo right
