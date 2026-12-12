#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -x configure ] || fail "there is no configure script yet"
[ -f Makefile.in ] || fail "Makefile.in was not generated"
./configure >/dev/null 2>&1 || fail "./configure fails"
echo right
