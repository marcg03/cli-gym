#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
ls dist/greet-1.0.tar.gz >/dev/null 2>&1 || fail "dist has no greet-1.0 source distribution"
ls dist/*.whl >/dev/null 2>&1 && fail "dist also has a wheel"
true
echo right
