#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
cmp -s default.nix "$CHALLENGE/start/default.nix" || fail "default.nix was changed"
out=$(nix build -f . --no-link 2>&1) || { echo "failed: nix build -f . still fails:"; echo "$out" | tail -n 4 | sed 's/^/  /'; exit 1; }
echo right
