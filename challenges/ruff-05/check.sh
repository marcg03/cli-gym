#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
ruff check -q >/dev/null 2>&1 || fail "ruff check still reports a problem"
grep -q noqa geo/__init__.py && fail "noqa only silences it: tell ruff the name is exported"
python3 -c 'from geo import area' 2>/dev/null || fail "from geo import area does not work anymore"
echo right
