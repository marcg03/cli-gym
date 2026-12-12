#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -d backup ] || fail "backup does not exist yet"
n=$(ls backup/*.narinfo 2>/dev/null | wc -l)
[ "$n" -ge 3 ] || fail "backup holds $n store paths, not the flake and its two inputs"
echo right
