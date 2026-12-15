#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
out=$(./viewer 2>&1) || fail "viewer fails: $out"
[ "$out" = "640x480" ] || fail "viewer prints: $out"
patchelf --print-needed viewer | grep -qx libimg.so.2 || fail "viewer doesn't ask for libimg.so.2"
[ -e lib/libimg.so.1 ] && fail "lib/libimg.so.1 should not exist"
echo right
