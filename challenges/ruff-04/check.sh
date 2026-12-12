#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
s=$(ruff check --show-settings app.py 2>/dev/null)
echo "$s" | grep -q 'line_length = 100' || fail "the line length is not 100"
ruff check -q app.py 2>/dev/null | grep -q I001 || fail "ruff does not check import sorting"
ruff check -q --select F app.py >/dev/null 2>&1 || fail "the default rules are not checked anymore"
echo right
