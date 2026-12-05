#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
nix-store --check-validity "$(nix eval --raw ./site#checks.x86_64-linux.lint.outPath)" 2>/dev/null || fail "the lint check is not built"
echo right
