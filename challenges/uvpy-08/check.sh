#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ "$(cat out.txt 2>/dev/null)" = "3 headings" ] || fail "out.txt is not mdcount's output for notes.md"
[ -e "$HOME/.local/bin/mdcount" ] && fail "mdcount was installed"
true
echo right
