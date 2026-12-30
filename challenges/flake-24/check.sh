#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f out.txt ] || fail "out.txt does not exist yet"
grep -q '^/nix/store' out.txt && fail "out.txt holds the package's store path, not the text"
[ "$(cat out.txt)" = "Release 3.2, 2 packages" ] || fail "out.txt is not the text of the top-level motd"
echo right
