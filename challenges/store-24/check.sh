#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -s closure.nar ] || fail "closure.nar does not exist yet"
t=$(mktemp -d); trap 'chmod -R u+w "$t"; rm -rf "$t"' EXIT
nix-store --store "local?root=$t" --import < closure.nar >/dev/null 2>&1 ||
  fail "nix-store --import can't load closure.nar (does it hold every path the others need?)"
nix-store --store "local?root=$t" --check-validity "$(readlink result)" 2>/dev/null ||
  fail "closure.nar does not hold result itself"
echo right
