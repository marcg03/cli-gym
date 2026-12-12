#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
alive shell-proj && [ -L proj/.direnv/flake-profile ] || fail "proj's shell is gone (gym restart)"
alive shell-api && fail "shell-api is still in the store"
alive shell-site && fail "shell-site is still in the store"
echo right
