#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pinned=$(gym-nixpkgs pinned)
[ -s out.txt ] || fail "out.txt is missing or empty"
got=$(cat out.txt)
[ "$got" != "$(nix eval --raw "path:$pinned#tinyfx.src.outPath" 2>/dev/null)" ] || fail "that is still the source of 1.4"
[ "$got" = "$(nix eval --raw "path:$pinned#tinyfx" --apply 't: (t.overrideAttrs { version = "1.5"; }).src.outPath' 2>/dev/null)" ] ||
  fail "out.txt does not hold the store path of tinyfx 1.5's released source"
nix-store --check-validity "$got" 2>/dev/null || fail "the path is right, but the source isn't in the store yet"
echo right
