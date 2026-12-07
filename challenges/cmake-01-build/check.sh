#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -x build/greet ] || fail "build/greet does not exist yet"
[ "$(build/greet)" = hello ] || fail "build/greet does not run"
[ -e CMakeCache.txt ] && fail "CMake was configured in the source folder (remove CMakeCache.txt and CMakeFiles)"
true
echo right
