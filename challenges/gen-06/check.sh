#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -L system ] && alive gen4 && alive ff121 || fail "the current generation is broken (gym restart)"
alive ff119 && fail "firefox 119 is still in the store"
alive ff120 && fail "firefox 120 is still in the store"
echo right
