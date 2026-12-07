#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
sed -n '/^\[dependency-groups\]/,/^\[/p' app/pyproject.toml 2>/dev/null | grep -q '"testkit' || fail "testkit is not in app's dev dependency group"
sed -n '/^dependencies/,/]/p' app/pyproject.toml | grep -q testkit && fail "testkit is also a normal dependency of app"
true
echo right
