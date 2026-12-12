#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -f out.txt ] || fail "out.txt does not exist yet"
want=$(jq -r .nodes.helpers.locked.rev flake.lock)
if [ "$(cat out.txt)" = "$want" ]; then echo right; exit 0; fi
[ "$(cat out.txt)" = "$(git -C helpers rev-parse HEAD)" ] &&
  fail "that is the newest commit of helpers, not the one the lock pins"
fail "out.txt does not hold the locked revision of helpers"
echo right
