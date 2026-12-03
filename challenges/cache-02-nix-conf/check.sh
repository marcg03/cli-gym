#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
  conf=$HOME/.config/nix/nix.conf
  [ -f "$conf" ] || fail "~/.config/nix/nix.conf does not exist yet"
  grep -q "file://$PWD/cache" "$conf" || fail "nix.conf does not list the cache"
  grep -qF "$(cat cache.pub)" "$conf" || fail "nix.conf does not trust the key in cache.pub"

# Substituted paths carry the cache's signature; paths built here say "ultimate".
substituted() { nix path-info --sigs "$1" 2>/dev/null | grep -q 'gym-cache-1:'; }
p=$(path app)
nix-store --check-validity "$p" 2>/dev/null || fail "app is not in the store yet"
substituted "$p" || fail "app was built here, not fetched from the cache (gym restart)"
echo right
