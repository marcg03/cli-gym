#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
sed -n '/^dependencies/,/]/p' app/pyproject.toml 2>/dev/null | grep -q '"geo' || fail "geo is not in app's dependencies"
grep -q '^name = "geo"' app/uv.lock 2>/dev/null || fail "app/uv.lock does not lock geo"
app/.venv/bin/python -I -c 'import geo' 2>/dev/null || fail "geo is not installed in app/.venv"
echo right
