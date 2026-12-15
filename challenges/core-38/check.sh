#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f walk.full ] || fail "no walk.full"
readelf -S walk.full | grep -q '\.debug_info' || fail "walk.full has no debug info"
nm walk.full 2>/dev/null | grep -q ' T total$' || fail "walk.full has no symbol table"
[ "$(readelf -n walk.full | grep 'Build ID')" = "$(readelf -n walk | grep 'Build ID')" ] || fail "walk.full is not the same build as walk"
./walk.full >/dev/null || fail "walk.full does not run"
echo right
