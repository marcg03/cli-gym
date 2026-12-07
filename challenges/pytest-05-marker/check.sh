#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ "$(sort ran.txt 2>/dev/null | tr '\n' ' ')" = "test_split test_strip test_upper " ] || fail "not exactly the tests without the slow marker ran (ran.txt lists the tests run; delete it to start over)"
echo right
