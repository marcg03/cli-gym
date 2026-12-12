#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
grep -q '^uv = ' .venv/pyvenv.cfg 2>/dev/null || fail "there is no .venv made by uv"
.venv/bin/python -I -c 'import geo' 2>/dev/null || fail "geo is not installed in .venv"
echo right
