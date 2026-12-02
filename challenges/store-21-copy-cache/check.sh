#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -d cache ] || fail "there is no cache folder yet"
[ -f cache/nix-cache-info ] || fail "cache has no nix-cache-info: it is not a binary cache"
for p in $(nix-store -qR ./result); do
  h=$(basename "$p" | cut -c1-32)
  [ -f "cache/$h.narinfo" ] || fail "$p is not in the cache"
done
echo right
