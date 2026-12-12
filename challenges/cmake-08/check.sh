#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ "$(greet/build/greet 2>/dev/null)" = hello ] || fail "greet/build/greet does not exist or run"
grep -q "^CMAKE_CACHEFILE_DIR:INTERNAL=$PWD/greet/build" greet/build/CMakeCache.txt || fail "greet/build is still the old build"
echo right
