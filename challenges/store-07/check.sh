#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -L result ] && nix-store --check-validity "$(readlink result)" 2>/dev/null ||
  fail "result is broken: its package was deleted (gym restart)"
dead=$(nix-store --gc --print-dead 2>/dev/null)
[ -z "$dead" ] || fail "these paths are still there:
$dead"
echo right
