#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
grep -q '"geo>=2"' app/pyproject.toml || fail "the edit to pyproject.toml is gone"
(cd app && uv lock --check -q >/dev/null 2>&1) || fail "app/uv.lock is still out of date"
echo right
