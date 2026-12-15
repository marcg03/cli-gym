#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
for f in index.html about.html img/logo.png; do
  [ -f "snap2/$f" ] || fail "snap2/$f is missing"
  cmp -s "site/$f" "snap2/$f" || fail "snap2/$f differs from site/$f"
done
[ "$(stat -c %i snap1/about.html)" = "$(stat -c %i snap2/about.html)" ] || fail "snap2/about.html is a full copy, not a hard link to snap1's"
[ "$(stat -c %i snap1/index.html)" = "$(stat -c %i snap2/index.html)" ] && fail "snap2/index.html shares snap1's file, but it changed"
echo right
