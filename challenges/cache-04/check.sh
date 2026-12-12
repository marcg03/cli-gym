#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -f out.txt ] || fail "out.txt does not exist yet"
h=$(basename "$(path app)" | cut -c1-32)
[ "$(cat out.txt)" = "$(sed -n 's/^NarHash: //p' cache/$h.narinfo)" ] || fail "out.txt is not app's NarHash"
echo right
