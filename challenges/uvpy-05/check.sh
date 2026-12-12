#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -e app/.venv/keep ] || fail "app/.venv was recreated"
app/.venv/bin/python -I -c 'import junk' 2>/dev/null && fail "junk is still installed in app/.venv"
app/.venv/bin/python -I -c 'import geo' 2>/dev/null || fail "geo, a locked dependency, is missing from app/.venv"
echo right
