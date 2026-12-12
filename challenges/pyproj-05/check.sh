#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
ls dist/greet-1.0.tar.gz dist/greet-1.0-*.whl >/dev/null 2>&1 || fail "dist does not have both the sdist and the wheel"
[ "$(grep -c 'PASSED' out.txt 2>/dev/null)" = 2 ] || fail "out.txt is not twine's check of both files"
echo right
