#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
grep -q '^CFLAGS = -O0 -g$' Makefile 2>/dev/null || fail "the project is not configured with CFLAGS -O0 -g"
[ -x greet ] || fail "greet is not built"
echo right
