#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ "$(sort ran.txt 2>/dev/null | tr '\n' ' ')" = "test_unicode_lower test_unicode_width " ] ||
  fail "not exactly the unicode tests ran (ran.txt lists the tests run; delete it to start over)"
echo right
