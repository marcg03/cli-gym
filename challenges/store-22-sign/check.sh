#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
for p in $(nix-store -qR ./result); do
  nix path-info --sigs "$p" | grep -q 'gym-1:' || fail "$p is not signed with gym-1 yet"
done
echo right
