#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
cp -r orbit.o static-libs build.sh "$w/" 2>/dev/null
(cd "$w" && bash build.sh >"$w/log" 2>&1) || fail "build.sh fails: $(tail -3 "$w/log")"
[ -x "$w/orbit" ] || fail "build.sh makes no orbit"
readelf -lW "$w/orbit" | grep -q INTERP && fail "orbit is not static"
[ "$("$w/orbit")" = 5.00 ] || fail "orbit prints: $("$w/orbit")"
echo right
