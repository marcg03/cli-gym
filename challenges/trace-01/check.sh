#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

out=$(./app 2>&1) || fail "./app still fails: $out"
echo right
