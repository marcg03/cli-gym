#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -f out.txt ] || fail "out.txt does not exist yet"
got=$(tr -d '"' < out.txt)
[ "$got" = "$PWD/img/result" ] && fail "img/result keeps viewer and libpng, not openssl"
[ "$got" = "$PWD/web/result" ] || fail "out.txt has '$got', which is not the root that keeps openssl"
echo right
