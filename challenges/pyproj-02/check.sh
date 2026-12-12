#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -x .venv/bin/greet ] || fail ".venv has no greet command: the project is not installed there"
f=$(.venv/bin/python -I -c 'import greet; print(greet.__file__)' 2>/dev/null)
[ "$f" = "$PWD/greet.py" ] || fail "greet is imported from $f, a copy, not this folder"
echo right
