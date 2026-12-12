#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ "$(.venv/bin/python -I -c 'import geo; print(geo.__version__)' 2>/dev/null)" = 1.5 ] || fail "the installed geo is not the newest one below 2.0"
echo right
