#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
l=$(nix registry list)
echo "$l" | grep -q "flake:old-project " && fail "old-project is still in the registry"
echo "$l" | grep -q "flake:nixpkgs " && echo "$l" | grep -q "flake:tools " ||
  fail "you removed more than old-project (gym restart)"
echo right
