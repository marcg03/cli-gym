#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -f out.txt ] || fail "out.txt does not exist yet"
want=$(for a in site api; do nix eval --raw ./site#$a.outPath; echo; done | sort)
[ "$(sort out.txt)" = "$want" ] || fail "out.txt does not hold the store paths of site and api"
for a in site api; do nix-store --check-validity "$(nix eval --raw ./site#$a.outPath)" 2>/dev/null || fail "$a is not built"; done
ls -d result* >/dev/null 2>&1 && fail "there is a result link"
true
echo right
