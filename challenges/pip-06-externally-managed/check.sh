#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
out=$(.venv/bin/python -I app.py 2>/dev/null)
[ "$out" = "Hello from geo 2.0!" ] || fail "app.py does not run with .venv's Python"
echo right
