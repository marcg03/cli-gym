#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
readelf -d lib/libgeo.so | grep -q 'Library soname: \[libgeo.so.1\]' || fail "libgeo.so has no SONAME libgeo.so.1"
[ -x app ] || fail "no app"
patchelf --print-needed app | grep -qx libgeo.so.1 || fail "app does not ask for libgeo.so.1"
[ "$(./app 2>&1)" = 5 ] || fail "app prints: $(./app 2>&1)"
echo right
