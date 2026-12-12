#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -f out.txt ] || fail "out.txt does not exist yet"
[ "$(cat out.txt)" = "$(nix hash convert --hash-algo sha256 --to sri "$(printf 'gym\n' | sha256sum | cut -c1-64)")" ] ||
  fail "out.txt is not the same hash in SRI form"
echo right
