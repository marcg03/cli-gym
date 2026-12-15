#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(LD_LIBRARY_PATH=new ./app 2>&1)" = new ] || fail "LD_LIBRARY_PATH=new ./app prints: $(LD_LIBRARY_PATH=new ./app 2>&1)"
[ "$(./app 2>&1)" = old ] || fail "./app prints: $(./app 2>&1)"
echo right
