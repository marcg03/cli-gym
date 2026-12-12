#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
grep -q 'geo/__init__.py' out.txt 2>/dev/null && grep -q '^Version: 1.5' out.txt || fail "out.txt is not pip's details and file list for geo"
echo right
