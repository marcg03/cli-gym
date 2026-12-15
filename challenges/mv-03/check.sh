#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -e build ] && fail "build still exists"
[ -f release/app ] || fail "release/app is missing"
[ -e release/build ] && fail "release/build exists: build went inside release"
echo right
