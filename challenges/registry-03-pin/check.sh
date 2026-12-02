#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
head=$(git -C tools rev-parse HEAD)
f=$HOME/.config/nix/registry.json
[ -f "$f" ] || fail "your registry is gone (gym restart)"
grep -q "$head" "$f" || fail "tools is not pinned to $head yet"
echo right
