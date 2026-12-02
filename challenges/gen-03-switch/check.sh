#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
links() { ls -d system-*-link 2>/dev/null | sed 's/system-\(.*\)-link/\1/' | sort -n | tr '\n' ' '; }
current() { readlink system | sed 's/system-\(.*\)-link/\1/'; }

  [ "$(current)" = 2 ] || fail "the current generation is $(current), not 2"
  [ "$(links)" = "1 2 3 4 " ] || fail "generations were deleted (gym restart)"
echo right
