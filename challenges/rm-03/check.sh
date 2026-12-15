#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
for f in app.bin config.yml; do
  [ -f "releases/v3/$f" ] || fail "releases/v3/$f is gone"
done
[ -e current ] || [ -L current ] && fail "current is still there"
echo right
