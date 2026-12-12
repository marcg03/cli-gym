#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -L docs-build ] || fail "docs-build is not a link yet"
[ "$(readlink docs-build)" = "$(nix eval --raw ./site#docs.outPath)" ] || fail "docs-build does not point to docs"
[ -L result ] && fail "there is still a result link"
true
echo right
