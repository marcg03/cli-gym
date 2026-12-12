#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
ruff check -q --select I app.py >/dev/null 2>&1 || fail "the imports in app.py are not sorted"
grep -q '^unused = 1' app.py || fail "something else than the imports changed"
echo right
