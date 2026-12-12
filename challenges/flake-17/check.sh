#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
out=$(eval "$(nix print-dev-env ./site#docs 2>/dev/null)" && echo "$DOCS_PORT") || fail "nix develop ./site#docs fails"
[ "$out" = 4000 ] || fail "DOCS_PORT is not 4000 in the docs shell"
echo right
