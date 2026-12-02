#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
p=$(path tools)
[ -L roots/tools ] || fail "roots/tools is not a symlink yet"
[ "$(readlink -f roots/tools)" = "$p" ] || [ "$(readlink roots/tools)" = "$p" ] ||
  fail "roots/tools does not point to tools"
nix-store --gc --print-roots 2>/dev/null | grep -F "$PWD/roots/tools" | grep -qF "$p" ||
  fail "roots/tools is a symlink, but not a registered GC root"
echo right
