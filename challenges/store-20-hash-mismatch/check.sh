#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
out=$(nix-build pkgs.nix -A src --no-out-link 2>&1) || fail "nix-build pkgs.nix -A src still fails:
$(echo "$out" | grep -A2 error:)"
echo right
