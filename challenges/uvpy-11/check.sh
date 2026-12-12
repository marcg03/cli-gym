#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
v=$(grep -A1 '^name = "geo"' app/uv.lock 2>/dev/null | sed -n 's/^version = "\(.*\)"/\1/p')
[ "$v" = 1.5 ] || fail "app/uv.lock locks geo $v, not the newest one app allows"
echo right
