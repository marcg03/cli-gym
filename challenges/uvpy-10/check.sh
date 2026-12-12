#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
grep -q '^# /// script' report.py || fail "report.py has no script metadata block"
[ ! -e pyproject.toml ] || fail "there is a pyproject.toml here: the script should not need a project"
[ "$(uv run -q report.py 2>/dev/null)" = "Hello from geo!" ] || fail "uv run report.py does not work"
echo right
