#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ "$(build/app 2>/dev/null)" = 42 ] || fail "build/app does not exist or run"
grep -Eq '(^|[^_])include_directories\(' CMakeLists.txt && fail "app gets include/ by hand, not from geo"
grep -Eq 'target_include_directories\(\s*geo\s+PUBLIC' CMakeLists.txt || fail "include/ is not a public include directory of geo"
echo right
