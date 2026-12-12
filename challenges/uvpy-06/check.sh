#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
v=$(python3 -c 'import sys; print("%d.%d" % sys.version_info[:2])')
[ "$(cat app/.python-version 2>/dev/null)" = "$v" ] || fail "app/.python-version does not pin $v"
echo right
