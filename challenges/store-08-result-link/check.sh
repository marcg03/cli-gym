#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -L proj/result ] && nix-store --check-validity "$(readlink proj/result)" 2>/dev/null ||
  fail "proj/result is broken (gym restart)"
alive big-game && fail "big-game is still in the store"
echo right
