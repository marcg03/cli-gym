#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
out=$(nix run ./site#tool 2>/dev/null) || fail "nix run ./site#tool fails"
[ "$out" = "tool-cli 1.0" ] || fail "nix run ./site#tool prints something else"
nix eval ./site#apps >/dev/null 2>&1 && fail "the flake has apps now; fix the package instead"
true
echo right
