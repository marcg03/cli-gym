#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
got=$(nix eval tools#answer 2>&1) || fail "nix eval tools#answer fails:
$got"
[ "$got" = 42 ] || fail "tools#answer is $got, from another flake"
echo right
