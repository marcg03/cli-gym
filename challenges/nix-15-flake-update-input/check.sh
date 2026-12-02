#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(nix eval .#answer 2>/dev/null)" = 63 ] || fail "the flake still uses the old helpers"
echo right
