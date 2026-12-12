#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for p in project project/README.md project/src project/src/main.c; do
  [ "$(stat -c %U $p)" = bob ] || fail "$p is owned by $(stat -c %U $p), not bob"
done
echo right
