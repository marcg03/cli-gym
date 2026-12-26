#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pinned=$(gym-nixpkgs pinned)
[ -s out.txt ] || fail "out.txt is missing or empty"
got=$(cat out.txt)
src() { nix eval --raw "path:$1#tinyfx.src.outPath" 2>/dev/null; }
[ "$got" != "$(src "$(gym-nixpkgs latest)")" ] || fail "that is tinyfx 1.6, but app uses 1.4"
[ "$got" = "$(src "$pinned")" ] || fail "out.txt does not hold the store path of tinyfx's released source at app's version"
nix-store --check-validity "$got" 2>/dev/null || fail "the path is right, but the source isn't in the store yet"
echo right
