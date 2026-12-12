#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
alive app || fail "app is gone (gym restart)"
gone=0
for i in 1 2 3 4 5 6; do alive cache-$i || gone=$((gone + 1)); done
[ "$gone" -ge 2 ] || fail "only $gone MiB of the unused cache paths was freed"
[ "$gone" -lt 6 ] || fail "every unused path is gone: that's a full GC (gym restart)"
echo right
