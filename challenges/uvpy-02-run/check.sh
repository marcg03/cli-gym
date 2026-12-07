#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -d app/.venv ] || fail "app has no environment (.venv) yet"
[ "$(cat app/out.txt 2>/dev/null)" = "Hello from geo!" ] || fail "app/out.txt is not report.py's output"
echo right
