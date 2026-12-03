#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
out=$(nix eval --raw ./site#page 2>/dev/null) || fail "nix eval --raw ./site#page still fails"
[ "$out" = "$(cat site/page.html)" ] || fail "it prints something other than site/page.html"
echo right
