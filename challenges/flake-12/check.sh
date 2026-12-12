#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
out=$(nix run ./site -- Marc 2>/dev/null) || fail "nix run ./site fails"
[ "$out" = "hello, Marc" ] || fail "nix run ./site does not run hello"
nix eval ./site#apps.x86_64-linux.default.type >/dev/null 2>&1 || fail "there is no apps.x86_64-linux.default"
echo right
