#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
root=${TMPDIR:-/tmp}/nix-root
alive fonts-a && alive fonts-b || fail "a fonts package was deleted (gym restart)"
a=$(stat -c %i "$root$(path fonts-a)"); b=$(stat -c %i "$root$(path fonts-b)")
[ "$a" = "$b" ] || fail "fonts-a and fonts-b are still two separate copies"
echo right
