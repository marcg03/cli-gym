#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
p=$(nix eval --raw ./site#app.outPath 2>/dev/null) || fail "site/flake.nix does not evaluate (gym restart)"
nix-store --check-validity "$p" 2>/dev/null || fail "app is not in the store yet"
nix path-info --sigs "$p" | grep -q 'gym-cache-1:' ||
  fail "app was built here, not fetched from the cache (gym restart)"
echo right
