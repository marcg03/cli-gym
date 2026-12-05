#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -f out.txt ] || fail "out.txt does not exist yet"
[ "$(cat out.txt)" = "$(printf 'fmt: 12 files formatted\nlint: no problems')" ] || fail "out.txt is not what check-all.sh prints with fmt and lint"
echo right
