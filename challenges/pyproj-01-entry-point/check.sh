#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
t=$(mktemp -d)
python3 -m pip install -q --no-build-isolation --no-deps --no-index --target "$t" . >/dev/null 2>&1 || { rm -rf "$t"; fail "pip can't install the project (pyproject.toml broken?)"; }
[ -x "$t/bin/greet" ] || { rm -rf "$t"; fail "installing makes no greet command"; }
out=$(PYTHONPATH=$t "$t/bin/greet" 2>&1); rm -rf "$t"
[ "$out" = "hello from greet" ] || fail "greet does not call greet.main"
echo right
