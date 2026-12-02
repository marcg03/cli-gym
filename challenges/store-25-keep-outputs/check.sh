#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
alive compiler || fail "compiler is not in the store any more (gym restart)"
nix-store --gc --print-dead 2>/dev/null | grep -qF "$(path compiler)" &&
  fail "a GC would still delete compiler"
echo right
