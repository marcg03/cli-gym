#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(head -c4 report | tail -c3)" = ELF ] || fail "report is no longer the ELF program"
out=$(./report 2>&1) || fail "./report still fails: $out"
echo right
