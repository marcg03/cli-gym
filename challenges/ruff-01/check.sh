#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
grep -q '^import os' app.py && fail "app.py still imports os, which it does not use"
python3 -c 'import ast,sys; ast.parse(open("app.py").read())' 2>/dev/null || fail "app.py is broken"
grep -q 'json.loads' app.py || fail "app.py lost code"
echo right
