#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
  out=$(nix eval --raw ./site#text 2>/dev/null) || fail "nix eval --raw ./site#text still fails"
  [ "$out" = "Authorized use only.
" ] || [ "$out" = "$(cat site/motd-src/motd.txt)" ] || fail "it prints something other than motd.txt"
echo right
