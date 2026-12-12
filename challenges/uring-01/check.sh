#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

out=$(./reader 2>&1) || fail "./reader still fails: $out"
echo right
