#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
grep -q '^CMAKE_BUILD_TYPE:STRING=Debug' build/CMakeCache.txt 2>/dev/null || fail "build is not configured as a Debug build"
readelf -S build/greet 2>/dev/null | grep -q '\.debug_info' || fail "build/greet has no debug information"
echo right
