#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
grep -q 'pkg_check_modules' CMakeLists.txt || fail "CMakeLists.txt does not ask pkg-config for geo"
[ "$(build/app 2>/dev/null)" = 42 ] || fail "build/app does not exist, or was built without geo's flags"
echo right
