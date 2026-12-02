#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
alive zlib || fail "zlib is not in the store any more (gym restart)"
out=$(nix store verify "$(path zlib)" 2>&1) || fail "zlib is still modified:
$out"
echo right
