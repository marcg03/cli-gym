#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
grep -q '^name = "greet"' greet/pyproject.toml 2>/dev/null || fail "greet/pyproject.toml does not exist or is not the project greet"
echo right
