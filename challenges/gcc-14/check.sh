#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
readelf -h libgeo.so 2>/dev/null | grep -q 'DYN' || fail "libgeo.so is not a shared library"
readelf -d app 2>/dev/null | grep -q 'NEEDED.*libgeo.so' || fail "app is not linked to libgeo.so"
[ "$(cat out.txt)" = "area 42" ] || fail "out.txt holds: $(cat out.txt)"
echo right
