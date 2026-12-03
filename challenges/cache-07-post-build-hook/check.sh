#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
grep -qs 'post-build-hook' "$HOME/.config/nix/nix.conf" || fail "nix.conf has no post-build-hook yet"
p=$(path tools)
nix-store --check-validity "$p" 2>/dev/null || fail "tools is not built yet"
[ -f "cache/$(basename "$p" | cut -c1-32).narinfo" ] || fail "tools was built, but is not in cache"
echo right
