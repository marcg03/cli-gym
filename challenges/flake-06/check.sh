#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -f out.txt ] || fail "out.txt does not exist yet"
[ "$(cat out.txt)" = "https://dev.example.org" ] || fail "out.txt is not the url with config-dev"
grep -q config-prod app/flake.nix || fail "app/flake.nix was edited (gym restart)"
echo right
