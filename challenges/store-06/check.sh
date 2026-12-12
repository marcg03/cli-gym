#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -f out.txt ] || fail "out.txt does not exist yet"
while read -r p; do
  case $p in /nix/store/*) nix-store --check-validity "$p" 2>/dev/null ||
    fail "$p is gone: you deleted it instead of listing it (gym restart)";; esac
done < out.txt
dead=$(nix-store --gc --print-dead 2>/dev/null | sort)
[ -n "$dead" ] || fail "nothing is dead any more (gym restart)"
[ "$(sort out.txt)" = "$dead" ] || fail "out.txt is not the list of dead paths"
echo right
