#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -f out.txt ] || fail "out.txt does not exist yet"
h=$(nix hash file release.tar.gz)
[ "$(cat out.txt)" = "$h" ] || fail "out.txt is not the SRI sha256 hash of release.tar.gz"
nix-store --check-validity "$(nix store add-file --dry-run release.tar.gz 2>/dev/null)" 2>/dev/null ||
  fail "release.tar.gz is not in the store yet"
echo right
