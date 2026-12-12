#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
nix eval ./site#formatter.x86_64-linux.name >/dev/null 2>&1 || fail "the flake has no formatter for x86_64-linux"
[ -f site/.tidied ] || fail "nix fmt has not run tidy in site yet"
echo right
