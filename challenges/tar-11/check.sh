#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f proj.tar.xz ] || fail "proj.tar.xz doesn't exist"
xz -t proj.tar.xz 2>/dev/null || fail "proj.tar.xz is not xz-compressed"
tar -tf proj.tar.xz | grep -qx proj/src/a.c || fail "proj.tar.xz doesn't hold proj/src/a.c"
echo right
