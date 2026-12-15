#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f b/libb.so ] && [ -f a/liba.so ] || fail "the libraries moved"
[ "$(./app 2>&1)" = 14 ] || fail "./app prints: $(./app 2>&1)"
echo right
