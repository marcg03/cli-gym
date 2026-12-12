#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
.venv/bin/pip check >/dev/null 2>&1 || fail "pip check still reports a problem"
[ "$(.venv/bin/python -I -c 'import shapes; print(shapes.__version__)' 2>/dev/null)" = 1.0 ] || fail "shapes is no longer installed"
echo right
